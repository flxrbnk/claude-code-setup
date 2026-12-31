# claude-code-setup

Ein Skript, das Claude Code, eine feste Auswahl an Skills (als Plugins) und Einstellungen installiert.

## Benutzen

Voraussetzung: Node.js (ponytail, caveman und `setup.sh`).

Einmal pro Rechner im Terminal:

```bash
git clone https://github.com/flxrbnk/claude-code-setup.git
```

`setup.sh` installiert zuerst Claude Code, falls es fehlt (macOS / Linux). Dann fragt es, ob es die Skills installieren und den Firma-Modus einrichten soll, und dann einzeln für jede Datei in `settings/`. Mit `j` antworten für ja.

Das Skript trägt `~/.local/bin` in `~/.bashrc` (oder `~/.zshrc`) ein, damit das Terminal `claude` findet. Danach ein neues Terminal öffnen und Claude Code mit `claude` starten, beim ersten Mal anmelden.

Der Firma-Modus sperrt Zertifikate, Geheimnisse, die Origin-URL und das Internet für Claude. Installationsbefehle führt man dann selbst aus.

## Nützliche Befehle

| Befehl | Erklärung |
|---|---|
| `/context` | Zeigt, wie viel Platz Skills, Tools und Verlauf im Kontextfenster belegen |
| `/usage` | Zeigt, wie viel vom Kontingent verbraucht ist |
| `/plugin` | Plugins ansehen, ein- und ausschalten |
| `/skills` | Listet die geladenen Skills auf |
| `/hooks` | Zeigt die eingerichteten Hooks |
| `/sandbox` | Zeigt, ob die Sandbox läuft und was fehlt |
| `/add-dir <Ordner>` | Gibt einen Ordner außerhalb des Projekts frei |
| `/clear` | Neues Gespräch mit leerem Kontext, spart Kontingent bei jeder neuen Aufgabe |
| `/compact` | Fasst den Verlauf zusammen und macht Platz |
| `/plan <Aufgabe>` | Claude plant erst, bevor es etwas ändert. Beim Zustimmen „manually approve edits“ wählen, dann fragt es vor jeder Änderung. Mit Shift+Tab wechselt man den Modus |
| `/rewind` | Setzt Gespräch oder Code auf einen früheren Stand zurück |
| `/superpowers:brainstorming <Idee>` | Claude fragt erst, was man will und warum, und schlägt Wege vor. Danach folgen Design, Plan und Umsetzung |
| `/mattpocock-skills:grill-me` | Interview, das Lücken im Plan findet |
| `/ponytail:ponytail off` | Schaltet Ponytail für die Sitzung ab |
| `/caveman:caveman` | Extrem knappe Antworten, „normal mode“ schaltet es wieder ab |
| `/graphify:graphify .` | Baut eine Übersicht des Projekts, `/graphify:graphify query "<Frage>"` fragt sie ab |
