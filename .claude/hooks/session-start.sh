#!/bin/bash
set -euo pipefail

# Only run in remote (web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

PIP_FLAGS="--quiet --break-system-packages"

# Workaround: PyJWT is installed by Debian without a RECORD file, which blocks
# pip from upgrading it. Pre-install it with --ignore-installed so downstream
# packages (e.g. mcp) that depend on a newer version can resolve correctly.
pip install $PIP_FLAGS --ignore-installed PyJWT

# Install Python dependencies for skills that have them
pip install $PIP_FLAGS -r "$CLAUDE_PROJECT_DIR/slack-gif-creator/requirements.txt"
pip install $PIP_FLAGS -r "$CLAUDE_PROJECT_DIR/mcp-builder/scripts/requirements.txt"

# Install additional packages used by document-skills and other scripts
pip install $PIP_FLAGS pymupdf python-pptx python-docx openpyxl yt-dlp
