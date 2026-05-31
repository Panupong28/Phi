#!/bin/bash
set -euo pipefail

# Only run in remote (web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

APP_DIR="/home/user/bom-llm-auto-gen"

# Clone repo if not already present
if [ ! -d "$APP_DIR" ]; then
  git clone https://github.com/Panupong28/bom-llm-auto-gen.git "$APP_DIR"
fi

# Install dependencies
cd "$APP_DIR"
npm install
