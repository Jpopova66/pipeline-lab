# Решение задания 1. Кэш зависимостей и сборки

В setup-python включён cache: pip с ключом по requirements-dev.txt. Buildx использует cache-from/cache-to type=gha, scope=dz3-final, mode=max.
Первый контрольный запуск [49733831275](https://github.com/Jpopova66/pipeline-lab/actions/runs/49733831275): docker 76 с, сборка с загрузкой 17 с. Повторный [49734201717](https://github.com/Jpopova66/pipeline-lab/actions/runs/49734201717): docker 70 с, сборка 9 с. Код приложения и Dockerfile между этими измерениями одинаковы. Время всего job сократилось умеренно: на него также влияют сеть, сканирование и публикация. Эти два измерения не являются статистической оценкой.
Скриншоты: [первый](../../report/screenshots/cache-cold.png), [повторный](../../report/screenshots/cache-warm.png). Данные шагов: [первый JSON](../../report/evidence/jobs-49733831275.json), [повторный JSON](../../report/evidence/jobs-49734201717.json).

[Полный отчёт](../../report/README.md)
