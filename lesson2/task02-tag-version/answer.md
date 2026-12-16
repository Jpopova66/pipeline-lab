# Решение задания 2. Версии и Git-теги

Настроены push main и tags v*. APP_VERSION передаётся при сборке: для релиза это версия без v, для ветки — SHA коммита. metadata-action создаёт semver и SHA-теги. latest обновляется только main: автоматический latest для semver отключён через flavor: latest=false.
[Релиз v0.1.0 прошёл CI](https://github.com/Jpopova66/pipeline-lab/actions/runs/49734225541). [Развёртывание](../../report/evidence/deploy-0.1.0.json) вернуло version: 0.1.0 и health: ok. [Теги GHCR](../../report/screenshots/ghcr-release-tags.png).
В исходной инструкции одновременно упоминаются latest для релиза и latest только main. Здесь соблюдено ограничение latest только main; релиз развёртывается по явной версии.

[Полный отчёт](../../report/README.md)
