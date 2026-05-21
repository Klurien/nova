#!/usr/bin/env bash
# Nova AI Framework — Install Script
# Auto-detects OS, checks for existing frameworks, installs missing ones.
set -euo pipefail

NOCOLOR='\033[0m'
CYAN='\033[36m'
GREEN='\033[32m'
YELLOW='\033[33m'
RED='\033[31m'
BOLD='\033[1m'

info()  { echo -e "${CYAN}ℹ${NOCOLOR} $1"; }
ok()    { echo -e "${GREEN}✓${NOCOLOR} $1"; }
warn()  { echo -e "${YELLOW}⚠${NOCOLOR} $1"; }
err()   { echo -e "${RED}✗${NOCOLOR} $1"; }

echo ""
echo -e "${CYAN}${BOLD}  Nova AI Framework — Installer v0.1.0${NOCOLOR}"
echo ""

# Detect OS
OS="unknown"
case "$(uname -s)" in
  Linux*)  OS="linux";;
  Darwin*) OS="macos";;
  *)       OS="unknown";;
esac
ok "Detected OS: ${OS}"

# Check dependencies
info "Checking dependencies..."
DEPS_MISSING=0
for dep in node python3 git; do
  if command -v "$dep" &>/dev/null; then
    ok "$dep found: $(command -v $dep)"
  else
    warn "$dep not found"
    DEPS_MISSING=$((DEPS_MISSING + 1))
  fi
done

# Check Docker (optional, needed for NemoClaw)
if command -v docker &>/dev/null; then
  ok "docker found: $(docker --version)"
else
  warn "docker not found (optional — needed for Nova Secure/NemoClaw sandbox)"
fi

# Framework checks
echo ""
info "Checking Nova framework components..."

check_framework() {
  local nova_name="$1"
  local bin="$2"
  local install_cmd="$3"
  if command -v "$bin" &>/dev/null; then
    ok "${nova_name} found"
  else
    warn "${nova_name} not found — install with: ${install_cmd}"
  fi
}

check_framework "Nova Core   (OpenClaw)"  "openclaw"   "npm install -g openclaw"
check_framework "Nova Agents (Hermes)"    "hermes"     "pip install hermes-agent"
check_framework "Nova Claude (OpenClaude)" "openclaude" "npm install -g openclaude"
check_framework "Nova Secure (NemoClaw)"  "nemoclaw"   "npm install -g nemoclaw"

# OpenDesign check
if [ -d "/home/nova/Documents/opendesign" ]; then
  ok "Nova Design   (OpenDesign) found"
else
  warn "Nova Design   (OpenDesign) not found — clone from github.com/nova-ai-framework/opendesign"
fi

# Install Nova CLI
echo ""
info "Installing Nova CLI..."
NOVA_BIN_DIR="$HOME/.local/bin"
mkdir -p "$NOVA_BIN_DIR"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cp "$SCRIPT_DIR/bin/nova" "$NOVA_BIN_DIR/nova"
chmod +x "$NOVA_BIN_DIR/nova"

if [[ ":$PATH:" == *":$NOVA_BIN_DIR:"* ]]; then
  ok "Nova CLI installed to ${NOVA_BIN_DIR}/nova"
else
  warn "Nova CLI installed to ${NOVA_BIN_DIR}/nova — add to PATH: export PATH=\"\$PATH:$NOVA_BIN_DIR\""
fi

# Summary
echo ""
echo -e "${CYAN}${BOLD}  ─────────────────────────────────────────${NOCOLOR}"
echo -e "${CYAN}${BOLD}  Nova AI Framework installation complete!${NOCOLOR}"
echo -e "${CYAN}${BOLD}  ─────────────────────────────────────────${NOCOLOR}"
echo ""
echo "  Run:  nova status"
echo "  Help: nova help"
echo "  Web:  open index.html in your browser"
echo ""