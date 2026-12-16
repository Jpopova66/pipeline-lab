# Решение задания 3. Проверка уязвимостей

Первый [запуск с HIGH и CRITICAL](https://github.com/Jpopova66/pipeline-lab/actions/runs/49731671591) завершился ошибкой: 58 записей уязвимость–пакет. После ignore-unfixed оставалось 9 исправимых HIGH, поэтому [gate снова не прошёл](https://github.com/Jpopova66/pipeline-lab/actions/runs/49732249147).
В Dockerfile обновлены libc6, libc-bin, libssl3t64, openssl, openssl-provider-legacy и libzstd1. Исправлены CVE-2026-136270, CVE-2026-107494, CVE-2026-124709 и CVE-2026-124851 (один CVE мог затрагивать несколько пакетов). После обновления исправимых HIGH/CRITICAL — 0.
Полный скан по-прежнему содержит 49 записей без доступного исправления. Они сохранены в отчёте; это не утверждение, что образ не имеет уязвимостей. Gate использует ignore-unfixed. .trivyignore содержит пояснения и дату повторной проверки, но не исключает ни одного CVE.
Доказательства: [полный исходный JSON](../../report/evidence/trivy-initial/trivy-full.json), [после исправления](../../report/evidence/trivy-fixed/trivy-full.json), [первый вывод](../../report/evidence/task03-before.txt), [9 исправимых](../../report/evidence/task03-filtered.txt), [скрин .trivyignore](../../report/screenshots/trivyignore-review.png).

[Полный отчёт](../../report/README.md)
