#!/usr/bin/env bash
# Installiert Claude Code, falls es fehlt, dazu Plugins, Rechte und Sandbox für alle Projekte auf diesem Rechner.
set -e

export PATH="$HOME/.local/bin:$PATH"
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash

# Die Sandbox braucht unter Linux bubblewrap und socat
if [[ $(uname) == Linux ]] && ! { command -v bwrap && command -v socat; } >/dev/null; then
  sudo apt-get install -y bubblewrap socat
fi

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
  claude plugin marketplace add "$m" --scope user
done

for p in "${plugins[@]}"; do
  claude plugin install "$p" --scope user
done

# Rechte und Sandbox aus .claude/settings.json zu den eigenen Einstellungen in ~/.claude/settings.json hinzufügen
node - "$(dirname "$0")/.claude/settings.json" ~/.claude/settings.json <<'JS'
const fs = require("fs");
const [quelle, ziel] = process.argv.slice(2);
const neu = JSON.parse(fs.readFileSync(quelle));
const settings = JSON.parse(fs.readFileSync(ziel));
settings.permissions ??= {};
for (const art in neu.permissions) {
  settings.permissions[art] = [...new Set([...(settings.permissions[art] ?? []), ...neu.permissions[art]])];
}
settings.sandbox = { ...settings.sandbox, ...neu.sandbox };
fs.writeFileSync(ziel, JSON.stringify(settings, null, 2) + "\n");
JS
