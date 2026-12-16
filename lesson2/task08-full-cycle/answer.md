# Решение задания 8. Полный цикл релиза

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

[Полный отчёт](../../report/README.md)
