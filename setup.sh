#!/usr/bin/env bash
# Installiert Claude Code, falls es fehlt, und auf Nachfrage Skills und Einstellungen für alle Projekte auf diesem Rechner.
set -eo pipefail
export PATH="$HOME/.local/bin:$PATH"

command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash

# In ~/.bashrc oder ~/.zshrc eintragen: PATH, damit neue Terminals claude und uv finden,
# und TMPDIR, weil Claude es in Befehlen benutzt und es unter Linux oft leer ist
rc=~/.$(basename "$SHELL")rc
for zeile in 'export PATH="$HOME/.local/bin:$PATH"' 'export TMPDIR="${TMPDIR:-/tmp}"'; do
  grep -qsxF "$zeile" "$rc" || printf '\n%s\n' "$zeile" >> "$rc"
done

read -p "Skills (Plugins) installieren? [j/n] " skills
read -p "Firma-Modus (restricted) einrichten? Sperren, Sandbox, Claude installiert nichts selbst [j/n] " firma

repo=$(dirname "$0")
ja=()
# Freigaben aus älteren Fassungen, die immer entfernt werden
nein=("$repo/firma/veraltet.json")
if [[ $firma == [jJ]* ]]; then ja+=("$repo/firma/settings.json"); else nein+=("$repo/firma/settings.json"); fi

# Jede Datei in settings/ ist einzeln wählbar, ein Nein entfernt sie wieder
for datei in "$repo"/settings/*.json; do
  read -p "Einstellungen \"$(basename "$datei" .json)\" installieren? [j/n] " antwort
  if [[ $antwort == [jJ]* ]]; then ja+=("$datei"); else nein+=("$datei"); fi
done

if [[ -f ~/.claude/settings.json ]]; then
  modus=m
  if [[ ${#ja[@]} -gt 0 ]]; then
    echo "Es gibt schon eine ~/.claude/settings.json."
    echo "  m = mergen: deine eigenen Einträge bleiben, Ja fügt hinzu, Nein entfernt"
    echo "  u = überschreiben: deine eigenen Einträge gehen verloren, nur die Plugin-Einträge bleiben"
    read -p "Mergen oder überschreiben? [m/u] " modus
    modus=${modus:-m}
  fi
fi

# Die Sandbox braucht unter Linux bubblewrap und socat
if [[ $firma == [jJ]* && $(uname) == Linux ]] && ! { command -v bwrap && command -v socat; } >/dev/null; then
  sudo apt-get install -y bubblewrap socat
fi

# Die gewählten Dateien in ~/.claude/settings.json eintragen, die abgelehnten entfernen
if [[ ${#ja[@]} -gt 0 || -f ~/.claude/settings.json ]]; then
  mkdir -p ~/.claude
  [[ -f ~/.claude/settings.json ]] || echo '{}' > ~/.claude/settings.json
  vorher=$(cat ~/.claude/settings.json)
  node - "$modus" ~/.claude/settings.json "${ja[@]}" -- "${nein[@]}" <<'JS'
const fs = require("fs");
const [modus, ziel, ...dateien] = process.argv.slice(2);
const lies = (datei) => JSON.parse(fs.readFileSync(datei));
const grenze = dateien.indexOf("--");
const ja = dateien.slice(0, grenze).map(lies);
const nein = dateien.slice(grenze + 1).map(lies);

function mische(alt, neu) {
  if (Array.isArray(neu)) return [...new Set([...(alt ?? []), ...neu])];
  if (typeof neu !== "object") return neu;
  const ergebnis = { ...alt };
  for (const name in neu) ergebnis[name] = mische(ergebnis[name], neu[name]);
  return ergebnis;
}

function entferne(alt, weg) {
  if (Array.isArray(alt)) return alt.filter((x) => !weg.includes(x));
  if (typeof alt !== "object") return alt === weg ? {} : alt;
  const ergebnis = { ...alt };
  for (const name in weg) {
    if (!(name in alt)) continue;
    ergebnis[name] = entferne(alt[name], weg[name]);
    if (typeof ergebnis[name] === "object" && !Object.keys(ergebnis[name]).length) delete ergebnis[name];
  }
  return ergebnis;
}

const alt = lies(ziel);
const { enabledPlugins, extraKnownMarketplaces } = alt;
const basis = /^u/i.test(modus) ? { enabledPlugins, extraKnownMarketplaces } : nein.reduce(entferne, alt);
fs.writeFileSync(ziel, JSON.stringify(ja.reduce(mische, basis), null, 2) + "\n");
JS
fi

# Eine CLAUDE.md-Vorlage über eine Zeile in ~/.claude/CLAUDE.md einbinden oder wieder entfernen
md_einbinden() { # $1 Quelle, $2 Zielname, $3 Antwort (j/n)
  zeile="@~/.claude/$2"
  if [[ $3 == [jJ]* ]]; then
    mkdir -p ~/.claude
    cp "$1" ~/.claude/"$2"
    grep -qsxF "$zeile" ~/.claude/CLAUDE.md 2>/dev/null || printf '\n%s\n' "$zeile" >> ~/.claude/CLAUDE.md
  elif [[ -f ~/.claude/$2 ]]; then
    rm -f ~/.claude/"$2"
    printf '%s\n' "$(grep -vxF "$zeile" ~/.claude/CLAUDE.md || true)" > ~/.claude/CLAUDE.md
  fi
}

# Firma-Modus: safe-Skripte für git und die Superpowers-Skripte, dazu der Hinweis in einer eigenen CLAUDE.md
if [[ $firma == [jJ]* ]]; then
  mkdir -p ~/.local/bin
  cp "$repo"/firma/safe-* ~/.local/bin/
else
  rm -f ~/.local/bin/safe-{git,diff,review,superpowers}
fi
md_einbinden "$repo/firma/CLAUDE.md" firma.md "$firma"

# Rückfrage vor Code- und Designänderungen ist immer an
md_einbinden "$repo/checkin/CLAUDE.md" checkin.md j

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

  # Graphify braucht uv und kann sich in der Sandbox nicht selbst installieren
  command -v uv >/dev/null || curl -LsSf https://astral.sh/uv/install.sh | sh
  uv tool install graphifyy

  # Impeccable lädt sein Programm beim ersten Aufruf nach ~/.impeccable/bin, in der Sandbox ginge das nicht
  "$(ls -dt ~/.claude/plugins/cache/impeccable/impeccable/*/skills/impeccable/scripts/impeccable | head -1)" engine-probe
fi

# Nach dem Mergen das Ergebnis zeigen
if [[ -n $modus && $modus != [uU]* ]]; then
  aenderung=$(diff <(printf '%s\n' "$vorher") ~/.claude/settings.json | sed -n 's/^< /- /p; s/^> /+ /p' || true)
  if [[ -n $aenderung ]]; then
    echo "Änderungen an ~/.claude/settings.json (- entfernt, + neu):"
    echo "$aenderung"
  else
    echo "~/.claude/settings.json unverändert."
  fi
fi

echo "Fertig. Jetzt ein neues Terminal öffnen oder hier ausführen: source $rc"
