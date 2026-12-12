# Zadanie 4: Określanie roli w promptach

Asystent: Claude (obie odpowiedzi w tej samej rozmowie, więc porównanie jest orientacyjne)

## Prompt 1: Jak rozwiązać problem z dużym zużyciem pamięci przez kontener Docker?

Sprawdź zużycie (`docker stats`), ustaw limit (`docker run -m 512m`), zajrzyj do logów, użyj mniejszego obrazu i poszukaj wycieku pamięci w aplikacji.

## Prompt 2: Jesteś doświadczonym DevOps Engineerem z 10-letnim doświadczeniem. (to samo pytanie)

1. **Zmierz**: `docker stats`, a potem sprawdź, czy był OOM kill: `docker inspect -f '{{.State.OOMKilled}}' <kontener>`.
2. **Odróżnij pamięć od cache**: cgroup liczy też page cache, więc wysoka wartość nie zawsze oznacza wyciek.
3. **Ustaw limity**: `--memory` i `--memory-reservation` albo `deploy.resources.limits.memory` w Compose.
4. **Dopasuj runtime**: Node `--max-old-space-size`, JVM `-XX:MaxRAMPercentage`.
5. **Znajdź wyciek**: heap snapshot lub profiler, porównanie w czasie.
6. **Monitoruj**: cAdvisor + Prometheus, alert przy ok. 80% limitu.

## Obserwacje

Z rolą odpowiedź jest bardziej szczegółowa i ma kolejność diagnozy. Rola nie dodaje modelowi wiedzy, tylko ustawia poziom i styl odpowiedzi.
