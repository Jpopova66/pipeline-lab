# ДЗ_3_Модуль_2 — сквозной пайплайн

**Попова Юлия Валерьевна**  
Семинар наставника, 2026/2027. Дата выполнения: 16.12.2026.

[Открытый репозиторий](https://github.com/Jpopova66/pipeline-lab) · [Исходное задание](https://github.com/vladoky/pipeline-lab-students)

## Проверка ранее выполненной части

Ранее выполненные задания lesson1 сохранены в репозитории: локальные проверки, lint/test CI, Docker, Trivy, GHCR, JCR pull-through и deployment. Ответы и скриншоты доступны в [lesson1](../lesson1/). В этой доработке выполнены все восемь заданий lesson2; ниже приведены реальные запуски, отрицательные проверки и итоговые результаты.

## Задание 1. Кэш зависимостей и сборки

В setup-python включён cache: pip с ключом по requirements-dev.txt. Buildx использует cache-from/cache-to type=gha, scope=dz3-final, mode=max.
Первый контрольный запуск [49733831275](https://github.com/Jpopova66/pipeline-lab/actions/runs/49733831275): docker 76 с, сборка с загрузкой 17 с. Повторный [49734201717](https://github.com/Jpopova66/pipeline-lab/actions/runs/49734201717): docker 70 с, сборка 9 с. Код приложения и Dockerfile между этими измерениями одинаковы. Время всего job сократилось умеренно: на него также влияют сеть, сканирование и публикация. Эти два измерения не являются статистической оценкой.
Скриншоты: [первый](screenshots/cache-cold.png), [повторный](screenshots/cache-warm.png). Данные шагов: [первый JSON](evidence/jobs-49733831275.json), [повторный JSON](evidence/jobs-49734201717.json).

## Задание 2. Версии и Git-теги

Настроены push main и tags v*. APP_VERSION передаётся при сборке: для релиза это версия без v, для ветки — SHA коммита. metadata-action создаёт semver и SHA-теги. latest обновляется только main: автоматический latest для semver отключён через flavor: latest=false.
[Релиз v0.1.0 прошёл CI](https://github.com/Jpopova66/pipeline-lab/actions/runs/49734225541). [Развёртывание](evidence/deploy-0.1.0.json) вернуло version: 0.1.0 и health: ok. [Теги GHCR](screenshots/ghcr-release-tags.png).
В исходной инструкции одновременно упоминаются latest для релиза и latest только main. Здесь соблюдено ограничение latest только main; релиз развёртывается по явной версии.

## Задание 3. Проверка уязвимостей

Первый [запуск с HIGH и CRITICAL](https://github.com/Jpopova66/pipeline-lab/actions/runs/49731671591) завершился ошибкой: 58 записей уязвимость–пакет. После ignore-unfixed оставалось 9 исправимых HIGH, поэтому [gate снова не прошёл](https://github.com/Jpopova66/pipeline-lab/actions/runs/49732249147).
В Dockerfile обновлены libc6, libc-bin, libssl3t64, openssl, openssl-provider-legacy и libzstd1. Исправлены CVE-2026-136270, CVE-2026-107494, CVE-2026-124709 и CVE-2026-124851 (один CVE мог затрагивать несколько пакетов). После обновления исправимых HIGH/CRITICAL — 0.
Полный скан по-прежнему содержит 49 записей без доступного исправления. Они сохранены в отчёте; это не утверждение, что образ не имеет уязвимостей. Gate использует ignore-unfixed. .trivyignore содержит пояснения и дату повторной проверки, но не исключает ни одного CVE.
Доказательства: [полный исходный JSON](evidence/trivy-initial/trivy-full.json), [после исправления](evidence/trivy-fixed/trivy-full.json), [первый вывод](evidence/task03-before.txt), [9 исправимых](evidence/task03-filtered.txt), [скрин .trivyignore](screenshots/trivyignore-review.png).

## Задание 4. Отладка сломанного pipeline

Последовательно воспроизведены и исправлены три ошибки:
1. Некорректный отступ YAML — [запуск 49731668995](https://github.com/Jpopova66/pipeline-lab/actions/runs/49731668995), [скрин](screenshots/broken-yaml.png). Исправлена структура YAML.
2. Заглавные буквы в имени образа — [49731775695](https://github.com/Jpopova66/pipeline-lab/actions/runs/49731775695), [лог](evidence/task04-lowercase.txt). Имя переведено в нижний регистр.
3. Push без авторизации GHCR — [49732110163](https://github.com/Jpopova66/pipeline-lab/actions/runs/49732110163), [лог](evidence/task04-no-login.txt). Добавлены login-action, GITHUB_TOKEN и packages: write.
После исправлений [broken workflow стал зелёным](https://github.com/Jpopova66/pipeline-lab/actions/runs/49732453379), [скрин](screenshots/broken-fixed.png). Затем broken.yml удалён; [в каталоге остался только ci.yml](screenshots/only-ci-workflow.png). Ошибочные версии сохранены в истории Git.

## Задание 5. Smoke-test опубликованного образа

Smoke — отдельный job после docker: авторизация, pull, запуск, ожидание HTTP /health, проверка версии в /. Для старта предусмотрены ограниченные повторы curl, включая ошибки соединения; логи и удаление контейнера выполняются always.
Проверена реальная отрицательная ситуация: /health возвращал HTTP 500, повторы исчерпались, [job завершился ошибкой](https://github.com/Jpopova66/pipeline-lab/actions/runs/49733495039). [Лог с 500](evidence/task05-negative.txt), [скрин](screenshots/smoke-negative.png). После восстановления приложения [весь pipeline прошёл](https://github.com/Jpopova66/pipeline-lab/actions/runs/49733831275).
Дополнительно при параллельном push ветки и тега обнаружена гонка общего SHA-тега: разные APP_VERSION попадали под одно имя. Финальный workflow проверяет образ по digest из конкретного шага publish и добавляет версию релиза в SHA-тег. [Контрольный запуск после исправления — success](https://github.com/Jpopova66/pipeline-lab/actions/runs/49735297056).

## Задание 6. Promotion в JCR

В JCR созданы два Docker-репозитория docker-staging-local и docker-release-local. Используется локальный адрес localhost:18081, так как прежний 8081 занят другим учебным стендом. Образ из GHCR сначала проходит через Docker remote/virtual JCR, затем получает staging-тег.
Выполнена команда jf rt docker-promote pipeline-lab docker-staging-local docker-release-local --source-tag=1.0.0 --target-tag=1.0.0 --copy=true. Аналогично перенесены 0.1.0 и 1.0.1. [Воспроизводимый скрипт](../scripts/promote.sh) читает учётные данные из переменных окружения.
Promotion переносит уже собранный образ между стадиями. Пересборка не выполняется; --copy=true оставляет staging-копию. SHA256 манифеста staging и release совпали:
- 0.1.0: 6f4aebc5970f742718d13b5f2df0d4f482e23d592c33ae30765bc822d752dfdd
- 1.0.0: 29a9df9f17ceac959fe7cb21a74893571d9922d091e369c16695b52f9285a756
- 1.0.1: 4bf73b82364c701e6cbba92c93bf916a348359afb08c1f8b56e6667da7baf070

Журналы и список файлов: [0.1.0](evidence/release-0.1.0/), [1.0.0](evidence/release-1.0.0/), [1.0.1](evidence/release-1.0.1/).

## Задание 7. Развёртывание и откат

В docker-compose.deploy.yml указан docker-release-local и параметр APP_TAG. Сначала развёрнута 1.0.0, затем 1.0.1 с видимым полем release_note: release 1.0.1. После этого APP_TAG изменён обратно на 1.0.0, выполнен compose up -d. Сборка не запускалась.
[Протокол отката](evidence/rollback-1.0.0.json): 4,775 секунды от запуска Compose до проверки версии и здоровья; version: 1.0.0, health: ok, rebuilt: false. Это меньше минуты. Старый образ уже был локально, поэтому время не включает скачивание по медленной сети.
Почему откат быстрый: меняется ссылка на ранее проверенный готовый образ. Почему нужен конкретный тег: latest изменяем и не гарантирует выбор старой версии. Для ещё более строгой воспроизводимости можно закреплять digest. Откат приложения сам по себе не откатывает изменения базы данных; в этой лабораторной приложение без БД.
После эксперимента снова развёрнута 1.0.1: [финальная проверка](evidence/deploy-1.0.1.json). Скрипт: [deploy.sh](../scripts/deploy.sh).

## Задание 8. Полный цикл релиза

Выполнена цепочка Git → lint/pytest → сборка → Trivy → GHCR → smoke → JCR staging → promotion → release → Compose → HTTP-проверка.
[CI v1.0.0](https://github.com/Jpopova66/pipeline-lab/actions/runs/49734749974) и [CI v1.0.1](https://github.com/Jpopova66/pipeline-lab/actions/runs/49734840630) успешны. [Финальная ветка main](https://github.com/Jpopova66/pipeline-lab/actions/runs/49735297056) также успешна. Контейнер после завершения работает на release 1.0.1, http://localhost:8080/health отвечает ok.
Проверочный список:
- broken.yml удалён, основной CI сохранён.
- .trivyignore содержит обоснование; CVE не скрыты.
- ветка main и релизные теги прошли проверки.
- deployment использует release-репозиторий и явную версию.
- откат 1.0.1 → 1.0.0 выполнен без сборки за 4,775 с.
- финальная версия 1.0.1 восстановлена.

Локальные URL доступны на машине выполнения. Проверяющий может изучить журналы и скриншоты в открытом GitHub без доступа к этому компьютеру. Для повторного запуска нужен собственный JCR и его учётные данные.

## Итоговые скриншоты

[Зелёный main](screenshots/final-main-success.png) · [Зелёный v1.0.1](screenshots/final-tag-success.png) · [Compose release](screenshots/release-compose.png) · [Финальное приложение 1.0.1](screenshots/deployed-1.0.1.png)

[Скриншот протокола отката: 4,775 секунды, rebuilt=false](screenshots/rollback-proof.png).
