#!/usr/bin/env bash
# Installiert Claude Code, falls es fehlt, und auf Nachfrage Skills und Einstellungen für alle Projekte auf diesem Rechner.
set -e

read -p "Skills (Plugins) installieren? [j/n] " skills

# Jede Datei in settings/ ist einzeln wählbar
einstellungen=()
for datei in "$(dirname "$0")"/settings/*.json; do
  read -p "Einstellungen \"$(basename "$datei" .json)\" installieren? [j/n] " antwort
  if [[ $antwort == [jJ]* ]]; then einstellungen+=("$datei"); fi
done

if [[ ${#einstellungen[@]} -gt 0 && -f ~/.claude/settings.json ]]; then
  echo "Es gibt schon eine ~/.claude/settings.json."
  echo "  m = mergen: deine Einträge bleiben, die neuen kommen dazu"
  echo "  u = überschreiben: deine Einträge gehen verloren, nur die Plugin-Einträge bleiben"
  read -p "Mergen oder überschreiben? [m/u] " modus
fi

export PATH="$HOME/.local/bin:$PATH"
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash

# Die Sandbox braucht unter Linux bubblewrap und socat
if [[ ${einstellungen[*]} == *restricted.json* && $(uname) == Linux ]] && ! { command -v bwrap && command -v socat; } >/dev/null; then
  sudo apt-get install -y bubblewrap socat
fi

# Die gewählten Dateien in ~/.claude/settings.json schreiben
if [[ ${#einstellungen[@]} -gt 0 ]]; then
  mkdir -p ~/.claude
  [[ -f ~/.claude/settings.json ]] || echo '{}' > ~/.claude/settings.json
  node - "$modus" ~/.claude/settings.json "${einstellungen[@]}" <<'JS'
const fs = require("fs");
const [modus, ziel, ...quellen] = process.argv.slice(2);
const lies = (datei) => JSON.parse(fs.readFileSync(datei));

function mische(alt, neu) {
  if (Array.isArray(neu)) return [...new Set([...(alt ?? []), ...neu])];
  if (typeof neu !== "object") return neu;
  const ergebnis = { ...alt };
  for (const name in neu) ergebnis[name] = mische(ergebnis[name], neu[name]);
  return ergebnis;
}

const alt = lies(ziel);
const { enabledPlugins, extraKnownMarketplaces } = alt;
const basis = /^u/i.test(modus) ? { enabledPlugins, extraKnownMarketplaces } : alt;
const neu = quellen.map(lies).reduce(mische, basis);
fs.writeFileSync(ziel, JSON.stringify(neu, null, 2) + "\n");
JS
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

if [[ $skills == [jJ]* ]]; then
  for m in "${marketplaces[@]}"; do
    claude plugin marketplace add "$m" --scope user
  done

  for p in "${plugins[@]}"; do
    claude plugin install "$p" --scope user
  done

  # Graphify kann sich in der Sandbox nicht selbst installieren
  uv tool install graphifyy
fi
