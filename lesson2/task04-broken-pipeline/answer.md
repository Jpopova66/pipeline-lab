# Решение задания 4. Отладка сломанного pipeline

Последовательно воспроизведены и исправлены три ошибки:
1. Некорректный отступ YAML — [запуск 49731668995](https://github.com/Jpopova66/pipeline-lab/actions/runs/49731668995), [скрин](../../report/screenshots/broken-yaml.png). Исправлена структура YAML.
2. Заглавные буквы в имени образа — [49731775695](https://github.com/Jpopova66/pipeline-lab/actions/runs/49731775695), [лог](../../report/evidence/task04-lowercase.txt). Имя переведено в нижний регистр.
3. Push без авторизации GHCR — [49732110163](https://github.com/Jpopova66/pipeline-lab/actions/runs/49732110163), [лог](../../report/evidence/task04-no-login.txt). Добавлены login-action, GITHUB_TOKEN и packages: write.
После исправлений [broken workflow стал зелёным](https://github.com/Jpopova66/pipeline-lab/actions/runs/49732453379), [скрин](../../report/screenshots/broken-fixed.png). Затем broken.yml удалён; [в каталоге остался только ci.yml](../../report/screenshots/only-ci-workflow.png). Ошибочные версии сохранены в истории Git.

[Полный отчёт](../../report/README.md)
