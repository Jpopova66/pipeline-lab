# Решение задания 5. Smoke-test опубликованного образа

Smoke — отдельный job после docker: авторизация, pull, запуск, ожидание HTTP /health, проверка версии в /. Для старта предусмотрены ограниченные повторы curl, включая ошибки соединения; логи и удаление контейнера выполняются always.
Проверена реальная отрицательная ситуация: /health возвращал HTTP 500, повторы исчерпались, [job завершился ошибкой](https://github.com/Jpopova66/pipeline-lab/actions/runs/49733495039). [Лог с 500](../../report/evidence/task05-negative.txt), [скрин](../../report/screenshots/smoke-negative.png). После восстановления приложения [весь pipeline прошёл](https://github.com/Jpopova66/pipeline-lab/actions/runs/49733831275).
Дополнительно при параллельном push ветки и тега обнаружена гонка общего SHA-тега: разные APP_VERSION попадали под одно имя. Финальный workflow проверяет образ по digest из конкретного шага publish и добавляет версию релиза в SHA-тег. [Контрольный запуск после исправления — success](https://github.com/Jpopova66/pipeline-lab/actions/runs/49735297056).

[Полный отчёт](../../report/README.md)
