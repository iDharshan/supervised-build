#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

MODE=""

usage() {
  cat <<EOF
Install supervised-build skill and subagents for Cursor.

Usage:
  $0 --user              Install to ~/.cursor/ (all projects on this machine)
  $0 --project           Install to .cursor/ in the current working directory

Examples:
  $0 --user
  cd /path/to/your-app && $0 --project
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --user) MODE="user" ;;
    --project) MODE="project" ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
  shift
done

if [[ -z "$MODE" ]]; then
  MODE="user"
fi

install_tree() {
  local skill_dest="$1"
  local agents_dest="$2"

  mkdir -p "$skill_dest" "$agents_dest"
  cp "$ROOT_DIR/skills/supervised-build/SKILL.md" "$skill_dest/"
  cp "$ROOT_DIR/agents/builder.md" "$agents_dest/"
  cp "$ROOT_DIR/agents/fixer.md" "$agents_dest/"
}

case "$MODE" in
  user)
    install_tree "$HOME/.cursor/skills/supervised-build" "$HOME/.cursor/agents"
    echo "Installed skill:  $HOME/.cursor/skills/supervised-build/SKILL.md"
    echo "Installed agents: $HOME/.cursor/agents/builder.md, fixer.md"
    ;;
  project)
    PROJECT_ROOT="$(pwd)"
    install_tree "$PROJECT_ROOT/.cursor/skills/supervised-build" "$PROJECT_ROOT/.cursor/agents"
    echo "Installed skill:  $PROJECT_ROOT/.cursor/skills/supervised-build/SKILL.md"
    echo "Installed agents: $PROJECT_ROOT/.cursor/agents/builder.md, fixer.md"
    ;;
esac

echo ""
echo "Reload Cursor (Developer: Reload Window), then run: /supervised-build @path/to/plan.md"