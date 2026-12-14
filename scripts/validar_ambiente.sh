#!/usr/bin/env bash
set -euo pipefail
printf '== Ferramentas locais ==\n'
for bin in ip ping nmap medusa smbclient; do
  if command -v "$bin" >/dev/null 2>&1; then printf '[OK] %s\n' "$bin"; else printf '[AUSENTE] %s\n' "$bin"; fi
done
printf '\n== Interfaces IPv4 locais ==\n'
ip -4 -brief addr || true
printf '\nNenhum teste de rede ou autenticação foi executado por este script.\n'
