#!/usr/bin/env bash
# Открывает OpenCode.app с поднятым шлюзом LiteLLM и Ollama: приложение из Finder не читает .env,
# а модели gateway без шлюза не отвечают. Запускай через ~/Applications/OpenCode.app (см. README).
set -euo pipefail

ROOT="$(cd "$(dirname "$(readlink -f "$0")")/.." && pwd)"

"$ROOT/scripts/gateway.sh" start >/dev/null 2>&1 || true
open -a "/Applications/OpenCode.app"
