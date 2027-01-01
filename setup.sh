#!/usr/bin/env bash
# Installiert Claude Code, falls es fehlt, und auf Nachfrage Skills und Einstellungen für alle Projekte auf diesem Rechner
# sowie die Neovim-Config, zsh mit .zshrc und tmux mit .tmux.conf.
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
read -p "Darf Claude außerhalb des Projektordners lesen? [j/n] " zugriff
read -p "Darf Claude ins Internet (Downloads, Installationen)? [j/n] " internet

repo=$(dirname "$0")
ja=()
# Einträge aus älteren Fassungen, die immer entfernt werden
nein=("$repo/isolation/veraltet.json")
# j = erlaubt (keine Einschränkung), sonst einschränken
if [[ $zugriff == [jJ]* ]]; then nein+=("$repo/isolation/projekt.json"); else ja+=("$repo/isolation/projekt.json"); fi
if [[ $internet == [jJ]* ]]; then nein+=("$repo/isolation/internet.json"); else ja+=("$repo/isolation/internet.json"); fi

# Jede Datei in settings/ ist einzeln wählbar, ein Nein entfernt sie wieder
for datei in "$repo"/settings/*.json; do
  read -p "Einstellungen \"$(basename "$datei" .json)\" installieren? [j/n] " antwort
  if [[ $antwort == [jJ]* ]]; then ja+=("$datei"); else nein+=("$datei"); fi
done

# nvim-treesitter in nvim/lazy-lock.json braucht 0.12
neovim_passt() {
  command -v nvim >/dev/null && nvim --headless -u NONE "+lua if vim.fn.has('nvim-0.12') == 0 then vim.cmd.cq() end" +qa
}

# Neovim, zsh und tmux gibt es nur unter Linux mit apt
if command -v apt-get >/dev/null; then
  read -p "Neovim-Config installieren (eine vorhandene wird gesichert)? [j/n] " nvim_config
  if [[ $nvim_config == [jJ]* ]] && ! neovim_passt; then
    echo "Die Config braucht Neovim 0.12 oder neuer, es fehlt oder ist älter."
    read -p "Neovim installieren (aktuelle stabile Version nach /opt)? [j/n] " neovim
    if [[ $neovim != [jJ]* ]]; then
      echo "Neovim-Config wird nicht installiert."
      nvim_config=n
    fi
  fi
  read -p "zsh mit Oh My Zsh und .zshrc installieren (eine vorhandene wird gesichert)? [j/n] " zsh
  read -p "tmux mit .tmux.conf installieren (eine vorhandene wird gesichert)? [j/n] " tmux
fi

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

# Die Sandbox (für Projekt- oder Internetsperre) braucht unter Linux bubblewrap und socat
if [[ ( $zugriff != [jJ]* || $internet != [jJ]* ) && $(uname) == Linux ]] && ! { command -v bwrap && command -v socat; } >/dev/null; then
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

# safe-Skripte und CLAUDE.md aus dem früheren Firma-Modus entfernen, falls noch vorhanden
rm -f ~/.local/bin/safe-{git,diff,review,superpowers}
md_einbinden x firma.md n

# Ohne Internet ein Hinweis, dass Claude nichts installieren kann
md_einbinden "$repo/isolation/internet.md" internet.md "$([[ $internet == [jJ]* ]] && echo n || echo j)"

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

klone() { # $1 GitHub-Repo, $2 Zielordner
  [[ -d $2 ]] || git clone --depth=1 "https://github.com/$1.git" "$2"
}

# Alle Dateien aus $1 als ~/.<name> ablegen (zsh/zshrc wird ~/.zshrc), abweichende vorher sichern
dotfiles() {
  for datei in "$1"/*; do
    ziel=~/.$(basename "$datei")
    cmp -s "$datei" "$ziel" && continue
    if [[ -e $ziel || -L $ziel ]]; then
      sicherung=$ziel.bak-$(date +%Y%m%d-%H%M%S)
      mv "$ziel" "$sicherung"
      echo "Gesichert: $sicherung"
    fi
    cp "$datei" "$ziel"
  done
}

if [[ $tmux == [jJ]* ]]; then
  if ! { command -v tmux && command -v git; } >/dev/null; then
    sudo apt-get update
    sudo apt-get install -y tmux git
  fi
  # Plugins aus tmux/tmux.conf, in den Ordnern, in denen TPM sie erwartet
  klone tmux-plugins/tpm ~/.tmux/plugins/tpm
  # Fester Stand, neuere Versionen haben andere Optionen als tmux/tmux.conf
  if [[ ! -d ~/.tmux/plugins/tmux ]]; then
    git clone https://github.com/catppuccin/tmux.git ~/.tmux/plugins/tmux
    git -C ~/.tmux/plugins/tmux checkout -q a556353d60833367b13739e660d4057a96f2f4fe
  fi
  dotfiles "$repo/tmux"
fi

if [[ $zsh == [jJ]* ]]; then
  if ! { command -v zsh && command -v git; } >/dev/null; then
    sudo apt-get update
    sudo apt-get install -y zsh git
  fi

  # Oh My Zsh, Plugins und Theme, die zsh/zshrc lädt
  omz=~/.oh-my-zsh
  klone ohmyzsh/ohmyzsh $omz
  klone zsh-users/zsh-autosuggestions $omz/custom/plugins/zsh-autosuggestions
  klone zsh-users/zsh-syntax-highlighting $omz/custom/plugins/zsh-syntax-highlighting
  klone zsh-users/zsh-completions $omz/custom/plugins/zsh-completions
  klone romkatv/powerlevel10k $omz/custom/themes/powerlevel10k
  dotfiles "$repo/zsh"

  if [[ $(getent passwd "$(id -un)" | cut -d: -f7) != */zsh ]]; then
    sudo chsh -s "$(command -v zsh)" "$(id -un)"
    echo "zsh ist ab der nächsten Anmeldung die Standard-Shell."
  fi
  rc=~/.zshrc
  starten="exec zsh"
fi

if [[ $nvim_config == [jJ]* ]]; then
  # Systempakete, die Neovim-Plugins und Mason brauchen
  pakete=()
  for paar in git:git curl:curl tar:tar unzip:unzip rg:ripgrep gcc:gcc node:nodejs npm:npm python3:python3; do
    command -v "${paar%%:*}" >/dev/null || pakete+=("${paar#*:}")
  done
  python3 -c 'import ensurepip' 2>/dev/null || pakete+=(python3-venv)
  if [[ ${#pakete[@]} -gt 0 ]]; then
    sudo apt-get update
    sudo apt-get install -y "${pakete[@]}"
  fi

  if [[ $neovim == [jJ]* ]]; then
    case $(uname -m) in
      x86_64) name=nvim-linux-x86_64 ;;
      aarch64 | arm64) name=nvim-linux-arm64 ;;
      *) echo "Für $(uname -m) gibt es kein fertiges Neovim." >&2; exit 1 ;;
    esac
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    curl -fL "https://github.com/neovim/neovim/releases/latest/download/$name.tar.gz" -o "$tmp/nvim.tar.gz"
    tar -C "$tmp" -xzf "$tmp/nvim.tar.gz"
    # Die alte Version erst löschen, wenn die neue vollständig da ist
    sudo rm -rf "/opt/$name"
    sudo cp -r "$tmp/$name" /opt/
    export PATH="/opt/$name/bin:$PATH"
    grep -qsF "/opt/$name/bin" "$rc" || printf '\n%s\n' "export PATH=\"/opt/$name/bin:\$PATH\"" >> "$rc"
  fi

  if ! neovim_passt; then
    echo "Neovim 0.12 oder neuer startet nicht, Config bleibt unverändert." >&2
    exit 1
  fi

  ziel=${XDG_CONFIG_HOME:-$HOME/.config}/nvim
  if [[ -e $ziel || -L $ziel ]]; then
    sicherung=$ziel.bak-$(date +%Y%m%d-%H%M%S)
    mv "$ziel" "$sicherung"
    echo "Alte Config gesichert: $sicherung"
  fi
  mkdir -p "$ziel"
  cp -r "$repo"/nvim/{init.lua,lua,lazy-lock.json,.stylua.toml} "$ziel"/

  echo "Plugins installieren ..."
  nvim --headless "+Lazy! restore" +qa

  echo "LSPs, Formatter und Debugger installieren ..."
  nvim --headless "+MasonInstall html-lsp css-lsp pyright ruff stylua prettier debugpy tree-sitter-cli" +qa

  echo "Treesitter-Parser installieren ..."
  nvim --headless "+luafile $repo/nvim/parser.lua" +qa

  echo "Für die Icons eine Nerd Font installieren und im Terminal einstellen: https://www.nerdfonts.com"
fi

echo "Fertig. Jetzt ein neues Terminal öffnen oder hier ausführen: ${starten:-source $rc}"
