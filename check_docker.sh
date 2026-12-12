#!/usr/bin/env bash
# Sprawdza, czy Docker działa; jeśli nie, próbuje go uruchomić (Linux z systemd).
if systemctl is-active --quiet docker; then
  echo "Docker działa."
  exit 0
fi

echo "Docker nie działa, próbuję uruchomić..."
if sudo systemctl start docker && systemctl is-active --quiet docker; then
  echo "Docker uruchomiony."
else
  echo "Nie udało się uruchomić Dockera." >&2
  exit 1
fi
