#!/usr/bin/env bash
# Cancore MCP one-command setup for Debian 13 and compatible Debian/Ubuntu systems.
# Review this script before running it. It installs missing software and updates Goose config.

set -Eeuo pipefail

MODEL="qwen2.5:3b"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/goose"
CONFIG_FILE="$CONFIG_DIR/config.yaml"
BACKUP_FILE="$CONFIG_FILE.cancore-backup-$(date +%Y%m%d-%H%M%S)"

info() { printf '\n[setup] %s\n' "$*"; }
fail() { printf '\n[error] %s\n' "$*" >&2; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }

[[ -r /etc/os-release ]] || fail "Cannot identify this Linux distribution."
. /etc/os-release
case "${ID:-}" in
  debian|ubuntu) ;;
  *) fail "This first release supports Debian/Ubuntu only. Detected: ${PRETTY_NAME:-unknown}" ;;
esac

if [[ "${EUID}" -eq 0 ]]; then
  fail "Run this script as your normal user, not with sudo."
fi

printf '%s\n' "Cancore MCP setup for Goose + Ollama + Qwen 2.5:3B"
printf '%s\n' "This will install missing software and back up your existing Goose config."
printf '%s\n' "It will not connect or authorize a wallet."
read -r -p "Continue? [y/N] " answer
[[ "$answer" =~ ^[Yy]$ ]] || exit 0

need_apt=0
for cmd in curl python3; do have "$cmd" || need_apt=1; done
if ! have node || ! have npm; then need_apt=1; fi
if ! python3 -c 'import yaml' >/dev/null 2>&1; then need_apt=1; fi

if (( need_apt )); then
  info "Installing required Debian packages (sudo password may be requested)"
  sudo apt-get update
  sudo apt-get install -y ca-certificates curl nodejs npm python3 python3-yaml
fi

if ! have ollama; then
  info "Installing Ollama using its official installer"
  curl -fsSL https://ollama.com/install.sh | sh
fi

if ! have goose; then
  info "Installing Goose CLI using the official installer"
  curl -fsSL https://github.com/block/goose/releases/download/stable/download_cli.sh | CONFIGURE=false bash
fi

export PATH="$HOME/.local/bin:$HOME/goose/bin:$PATH"
have ollama || fail "Ollama is not on PATH. Open a new terminal and rerun this script."
have goose || fail "Goose CLI is not on PATH. Open a new terminal and rerun this script."
have node || fail "Node.js installation did not complete."
have npx || fail "npx is missing; reinstall Node.js/npm and rerun."

if have systemctl && systemctl list-unit-files ollama.service >/dev/null 2>&1; then
  info "Starting the Ollama service"
  sudo systemctl enable --now ollama
fi

info "Downloading model $MODEL if it is not already installed"
ollama pull "$MODEL"

info "Preparing Goose configuration"
mkdir -p "$CONFIG_DIR"
if [[ -f "$CONFIG_FILE" ]]; then
  cp -p "$CONFIG_FILE" "$BACKUP_FILE"
  info "Existing config backed up to $BACKUP_FILE"
fi

python3 - "$CONFIG_FILE" "$MODEL" <<'PY'
import sys
from pathlib import Path
import yaml

path = Path(sys.argv[1])
model = sys.argv[2]
config = {}
if path.exists():
    with path.open("r", encoding="utf-8") as stream:
        loaded = yaml.safe_load(stream)
    if loaded is not None and not isinstance(loaded, dict):
        raise SystemExit("Existing Goose config is not a YAML mapping; left it unchanged.")
    config = loaded or {}

providers = config.setdefault("providers", {})
if not isinstance(providers, dict):
    raise SystemExit("The 'providers' setting is not a mapping; left config unchanged.")
ollama = providers.setdefault("ollama", {})
if not isinstance(ollama, dict):
    raise SystemExit("The existing Ollama provider setting is not a mapping; left config unchanged.")
ollama.update({"enabled": True, "model": model, "configured": True})
config["active_provider"] = "ollama"

extensions = config.setdefault("extensions", {})
if not isinstance(extensions, dict):
    raise SystemExit("The 'extensions' setting is not a mapping; left config unchanged.")
cancore = extensions.setdefault("cancore", {})
if not isinstance(cancore, dict):
    raise SystemExit("The existing Cancore extension setting is not a mapping; left config unchanged.")
cancore.update({
    "name": "Cancore MCP",
    "cmd": "npx",
    "args": ["-y", "@cancore/mcp"],
    "envs": {
        "CANCORE_API_URL": "https://api.cancore.io",
        "CANCORE_APP_URL": "https://cancore.io",
    },
    "enabled": True,
    "type": "stdio",
    "timeout": 300,
})

tmp = path.with_suffix(path.suffix + ".tmp")
with tmp.open("w", encoding="utf-8") as stream:
    yaml.safe_dump(config, stream, sort_keys=False, allow_unicode=True)
tmp.replace(path)
PY

info "Setup complete"
printf '%s\n' "Model: $MODEL"
printf '%s\n' "Goose config: $CONFIG_FILE"
printf '%s\n' "Next: launch Goose with 'goose session' and verify the Cancore MCP extension."
printf '%s\n' "Wallet access is not granted by this script. Connect only when you initiate it, compare the consent code, and approve in your wallet."
