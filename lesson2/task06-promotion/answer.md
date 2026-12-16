# Решение задания 6. Promotion в JCR

В JCR созданы два Docker-репозитория docker-staging-local и docker-release-local. Используется локальный адрес localhost:18081, так как прежний 8081 занят другим учебным стендом. Образ из GHCR сначала проходит через Docker remote/virtual JCR, затем получает staging-тег.
Выполнена команда jf rt docker-promote pipeline-lab docker-staging-local docker-release-local --source-tag=1.0.0 --target-tag=1.0.0 --copy=true. Аналогично перенесены 0.1.0 и 1.0.1. [Воспроизводимый скрипт](../../scripts/promote.sh) читает учётные данные из переменных окружения.
Promotion переносит уже собранный образ между стадиями. Пересборка не выполняется; --copy=true оставляет staging-копию. SHA256 манифеста staging и release совпали:
- 0.1.0: 6f4aebc5970f742718d13b5f2df0d4f482e23d592c33ae30765bc822d752dfdd
- 1.0.0: 29a9df9f17ceac959fe7cb21a74893571d9922d091e369c16695b52f9285a756
- 1.0.1: 4bf73b82364c701e6cbba92c93bf916a348359afb08c1f8b56e6667da7baf070

Журналы и список файлов: [0.1.0](../../report/evidence/release-0.1.0/), [1.0.0](../../report/evidence/release-1.0.0/), [1.0.1](../../report/evidence/release-1.0.1/).

[Полный отчёт](../../report/README.md)
