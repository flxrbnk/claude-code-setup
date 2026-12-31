#!/usr/bin/env bash
# Installiert Claude Code, falls es fehlt, dazu Plugins und Einstellungen für alle Projekte auf diesem Rechner.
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
  JuliusBrussee/caveman
)

plugins=(
  superpowers@claude-plugins-official
  mattpocock-skills@claude-plugins-official
  document-skills@anthropic-agent-skills
  ponytail@ponytail
  ui-ux-pro-max@ui-ux-pro-max-skill
  graphify@graphify
  impeccable@impeccable
  caveman@caveman
)

for m in "${marketplaces[@]}"; do
  claude plugin marketplace add "$m" --scope user
done

for p in "${plugins[@]}"; do
  claude plugin install "$p" --scope user
done

# .claude/settings.json in die eigenen Einstellungen in ~/.claude/settings.json einfügen
node - "$(dirname "$0")/.claude/settings.json" ~/.claude/settings.json <<'JS'
const fs = require("fs");
const [quelle, ziel] = process.argv.slice(2);
const lies = (datei) => JSON.parse(fs.readFileSync(datei));

function mische(alt, neu) {
  if (Array.isArray(neu)) return [...new Set([...(alt ?? []), ...neu])];
  if (typeof neu !== "object") return neu;
  const ergebnis = { ...alt };
  for (const name in neu) ergebnis[name] = mische(ergebnis[name], neu[name]);
  return ergebnis;
}

fs.writeFileSync(ziel, JSON.stringify(mische(lies(ziel), lies(quelle)), null, 2) + "\n");
JS

# Graphify kann sich in der Sandbox nicht selbst installieren
uv tool install graphifyy
