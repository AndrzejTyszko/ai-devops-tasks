# Zadanie 7: Prosty skrypt Bash

Asystent: Claude. Skrypt: `check_docker.sh`.

## Wyjaśnienie dla początkującego

- `#!/usr/bin/env bash`: skrypt ma uruchomić interpreter bash.
- `if systemctl is-active --quiet docker; then`: pytamy system, czy usługa docker działa; `--quiet` nic nie wypisuje, liczy się kod wyjścia.
- `echo "Docker działa."` i `exit 0`: komunikat i koniec z kodem sukcesu.
- `fi`: koniec warunku.
- `echo "Docker nie działa..."`: informacja przed próbą startu.
- `sudo systemctl start docker && ...`: start usługi z uprawnieniami administratora; `&&` wykonuje sprawdzenie tylko, gdy start się udał.
- `else`: gdy się nie udało, komunikat trafia na strumień błędów (`>&2`), a `exit 1` sygnalizuje błąd.

Wymaga Linuksa z systemd. Nie zadziała z Docker Desktop na Windows.
