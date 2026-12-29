#!/usr/bin/env bash
# 1Password currently serves ~/code/.env.local with a truncated header line; keep only KEY=value lines.
set -a
. <(grep -E '^[A-Za-z_][A-Za-z0-9_]*=' "$HOME/code/.env.local")
set +a
