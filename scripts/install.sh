#!/bin/sh
# Installs gitleaks for the current OS (if missing) and the pre-commit hook.
# Usage: curl -fsSL https://raw.githubusercontent.com/zero23-eu/kbot-test-gitleaks/main/scripts/install.sh | sh
set -e

VERSION=8.30.1
BASE=https://raw.githubusercontent.com/zero23-eu/kbot-test-gitleaks/main

if ! gitleaks version 2>/dev/null | grep -q "$VERSION"; then
  case "$(uname -s)" in
    Linux) OS=linux ;;
    Darwin) OS=darwin ;;
    *) echo "Unsupported OS: $(uname -s)"; exit 1 ;;
  esac
  case "$(uname -m)" in
    x86_64|amd64) ARCH=x64 ;;
    arm64|aarch64) ARCH=arm64 ;;
    *) echo "Unsupported arch: $(uname -m)"; exit 1 ;;
  esac
  curl -fsSL "https://github.com/gitleaks/gitleaks/releases/download/v${VERSION}/gitleaks_${VERSION}_${OS}_${ARCH}.tar.gz" | tar -xz -C /tmp gitleaks
  mkdir -p "$HOME/.local/bin"
  mv /tmp/gitleaks "$HOME/.local/bin/gitleaks"
  echo "gitleaks installed to ~/.local/bin (make sure it is in PATH)"
fi

ROOT=$(git rev-parse --show-toplevel)
curl -fsSL "$BASE/scripts/pre-commit" -o "$ROOT/.git/hooks/pre-commit"
chmod +x "$ROOT/.git/hooks/pre-commit"
git config hooks.gitleaks true
echo "pre-commit hook installed and enabled"
