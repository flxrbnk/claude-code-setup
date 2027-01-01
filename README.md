# terminal-setup

`setup.sh` installiert auf Nachfrage Claude Code, eine feste Auswahl an Skills und Einstellungen.

```bash
git clone https://github.com/flxrbnk/terminal-setup.git
```

## Neovim

`setup.sh` installiert auf Nachfrage auch meine Neovim-Config und Neovim, falls es fehlt oder zu alt ist. Details in [nvim/README.md](nvim/README.md).

## zsh

`setup.sh` installiert auf Nachfrage auch zsh mit [Oh My Zsh](https://ohmyz.sh), Powerlevel10k, drei Plugins und der `.zshrc` aus `zsh/` und macht zsh zur Standard-Shell. Eine vorhandene `.zshrc` wird als `.zshrc.bak-<Datum>` gesichert.

## tmux

`setup.sh` installiert auf Nachfrage auch tmux mit dem Theme Catppuccin und der `.tmux.conf` aus `tmux/`. Eine vorhandene `.tmux.conf` wird als `.tmux.conf.bak-<Datum>` gesichert.

## Nützliche Claude Code Befehle

| Befehl | Erklärung |
|---|---|
| `/clear` | Neues Gespräch mit leerem Kontext, spart Kontingent bei jeder neuen Aufgabe |
| `/context` | Zeigt, wie viel Platz Skills, Tools und Verlauf im Kontextfenster belegen |
| `/usage` | Zeigt, wie viel vom Kontingent verbraucht ist |
| `/plugin` | Plugins ansehen, ein- und ausschalten |
| `/skills` | Listet die geladenen Skills auf |
| `/hooks` | Zeigt die eingerichteten Hooks |
| `/sandbox` | Zeigt, ob die Sandbox läuft und was fehlt |
| `/add-dir <Ordner>` | Gibt einen Ordner außerhalb des Projekts frei |
| `/compact` | Fasst den Verlauf zusammen und macht Platz |
| `/plan <Aufgabe>` | Claude plant erst, bevor es etwas ändert. Beim Zustimmen „manually approve edits“ wählen, dann fragt es vor jeder Änderung. Mit Shift+Tab wechselt man den Modus |
| `/rewind` | Setzt Gespräch oder Code auf einen früheren Stand zurück |
| `/superpowers:brainstorming <Idee>` | Claude fragt erst, was man will und warum, und schlägt Wege vor. Danach folgen Design, Plan und Umsetzung |
| `/mattpocock-skills:grill-me` | Interview, das Lücken im Plan findet |
| `/ponytail:ponytail off` | Schaltet Ponytail für die Sitzung ab |
| `/caveman:caveman` | Extrem knappe Antworten, „normal mode“ schaltet es wieder ab |
| `/graphify:graphify .` | Baut eine Übersicht des Projekts, `/graphify:graphify query "<Frage>"` fragt sie ab |
