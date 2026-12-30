#!/usr/bin/env bash
# Installiert Claude Code, falls es fehlt, und die Plugins für das Projekt, in dem das Skript gestartet wird.
set -e

export PATH="$HOME/.local/bin:$PATH"
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash

marketplaces=(
  anthropics/claude-plugins-official
  anthropics/skills
  DietrichGebert/ponytail
  nextlevelbuilder/ui-ux-pro-max-skill
  Graphify-Labs/graphify
  pbakaus/impeccable
)

plugins=(
  superpowers@claude-plugins-official
  mattpocock-skills@claude-plugins-official
  document-skills@anthropic-agent-skills
  ponytail@ponytail
  ui-ux-pro-max@ui-ux-pro-max-skill
  graphify@graphify
  impeccable@impeccable
)

for m in "${marketplaces[@]}"; do
  claude plugin marketplace add "$m" --scope project
done

for p in "${plugins[@]}"; do
  claude plugin install "$p" --scope project
done

# Eigene Befehle für alle Projekte
mkdir -p ~/.claude/commands
cp "$(dirname "$0")"/commands/*.md ~/.claude/commands/
