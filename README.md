# claude-code-setup

Ein Skript, das Claude Code, eine feste Auswahl an Skills (als Plugins) und Einstellungen installiert.

## Benutzen

Voraussetzung: Node.js (ponytail, caveman und `setup.sh`).

Einmal pro Rechner im Terminal:

```bash
git clone https://github.com/flxrbnk/claude-code-setup.git
./claude-code-setup/setup.sh
```

`setup.sh` installiert zuerst Claude Code, falls es fehlt (macOS / Linux). Dann fragt es, ob es die Skills installieren und den Firma-Modus einrichten soll, und dann einzeln für jede Datei in `settings/`. Mit `j` antworten für ja.

Das Skript trägt `~/.local/bin` in `~/.bashrc` (oder `~/.zshrc`) ein, damit das Terminal `claude` findet. Danach ein neues Terminal öffnen und Claude Code mit `claude` starten, beim ersten Mal anmelden.

**Skills:** Das Skript installiert diese Plugins: superpowers, mattpocock-skills, document-skills, ponytail, ui-ux-pro-max, graphify, impeccable und caveman. Sie gelten in allen Projekten auf dem Rechner. Für graphify installiert es auch [uv](https://docs.astral.sh/uv/), falls es fehlt. In einem einzelnen Projekt abschalten: `claude plugin disable <name> --scope local`.

**Einstellungen:** Das Skript schreibt die gewählten Dateien in `~/.claude/settings.json`, sie gelten dann in allen Projekten. Gibt es die Datei schon, fragt es:

- **Mergen:** Eigene Einträge bleiben, die neuen kommen dazu. Bei gleichen Einzelwerten gewinnt die neue Datei. Regeln, die hier entfernt wurden, muss man dort von Hand löschen.
- **Überschreiben:** Eigene Einträge gehen verloren, nur die Plugin-Einträge bleiben.

Zur Auswahl stehen:

- `caveman-manuell`: Claude nutzt caveman nur bei Bedarf oder nach `/caveman:caveman`. Ohne diese Datei läuft es in jeder Sitzung automatisch mit.
- `plan-modus`: Claude startet immer im Plan-Modus. Es schaut sich erst um und legt einen Plan vor, Dateien ändert es erst nach Zustimmung. Ohne diese Datei startet Claude Code im Auto-Modus und legt direkt los.

Für eine weitere Auswahl einfach eine neue `.json`-Datei in `settings/` legen.

**Firma-Modus (restricted):** Er besteht aus zwei Dateien.

- `firma/settings.json`: Lesesperren und Sandbox, kommt wie die anderen Einstellungen in `~/.claude/settings.json`.
- `firma/CLAUDE.md`: sagt Claude, dass es nichts installieren kann und dir die Installationsbefehle geben soll. Das Skript legt sie als `~/.claude/firma.md` ab und bindet sie mit einer Zeile in `~/.claude/CLAUDE.md` ein, der Rest dieser Datei bleibt.

Zum Abschalten `setup.sh` ohne Firma-Modus, aber mit `caveman-manuell` ausführen, „überschreiben“ wählen und `~/.claude/firma.md` löschen.

Das bewirken die Einstellungen:

- **Origin-URL und E-Mail aus Git sind gesperrt**, damit das Modell nicht sieht, wohin das Repo gehört. `status`, `diff`, `add`, `commit` und `branch` gehen, `log`, `show` und `blame` nicht. `push`, `pull`, `fetch`, `remote` und `config` macht man selbst im Terminal.
- **Geheimes ist gesperrt:** `.env`-Dateien und die Ordner `secrets/` und `certificates/`.
- **Spuren der Firma im System sind gesperrt:** der Zertifikatsspeicher, Firmen-Einstellungen in `/etc`, die Protokolle in `/var/log` und Befehle wie `env` und `hostname`. Claude Code selbst und Git nutzen alles weiter. Programme, die Claude startet, sehen noch `/etc/hosts` (sonst fehlt `localhost`), den Rechnernamen und die Umgebungsvariablen.
- **Lesen nur im Projekt:** Andere Ordner mit `/add-dir` freigeben.
- **[Sandbox](https://code.claude.com/docs/en/sandboxing):** Die Sperren gelten auch für Shell-Befehle und Skripte. Sie schreiben nur im Projektordner und haben kein Internet, Claude kann also nichts herunterladen oder installieren. Pakete installiert man selbst im Terminal. Unter Linux installiert das Skript dafür `bubblewrap` und `socat` und fragt nach dem Passwort.

Zur Sandbox:

- Läuft sie? In Claude Code `/sandbox` eingeben. Fehlt etwas, steht dort der Grund.
- Befehle an der Sandbox vorbei („unsandboxed“) sind abgeschaltet.
- Wird ein Programm aus dem Home-Ordner nicht gefunden, seinen Ordner unter `sandbox.filesystem.allowRead` ergänzen.
- Git braucht die gesperrte Datei `.git/config` und läuft deshalb nur über die Ausnahmen in `sandbox.excludedCommands`. Mit einer Pipe, zum Beispiel `git diff | head`, scheitert es.
- Die Skripte von superpowers und document-skills laufen außerhalb der Sandbox, sonst scheitern sie. Claude kann Plugin-Dateien lesen, aber nicht ändern.
- Meldet jeder Befehl einen Fehler von graphify, kommt `uvx` nicht ins Internet. Im Firmennetz hilft eventuell `export UV_SYSTEM_CERTS=1` in `~/.bashrc`.
- `docker` braucht eine Ausnahme unter `sandbox.excludedCommands`.
- Eigene Ausnahmen in `firma/settings.json` eintragen und `setup.sh` neu ausführen, sonst sind sie beim nächsten Überschreiben weg.

Weitere Plugins im Skript unter `plugins` ergänzen, die Quelle unter `marketplaces`.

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

## Claude Code von Hand installieren

- macOS / Linux: `curl -fsSL https://claude.ai/install.sh | bash`
- Windows (PowerShell): `irm https://claude.ai/install.ps1 | iex`

## Aufbau

| Datei | Zweck |
|---|---|
| `setup.sh` | Installiert Claude Code und auf Nachfrage Skills und Einstellungen für den ganzen Rechner |
| `firma/` | Einstellungen und `CLAUDE.md` für den Firma-Modus |
| `settings/` | Weitere Einstellungen, einzeln wählbar in `setup.sh` |

## MCP-Server

MCP-Server werden pro Projekt eingerichtet. Für GitHub im jeweiligen Projekt eine `.mcp.json` anlegen und `GITHUB_TOKEN` als Umgebungsvariable setzen:

```json
{
  "mcpServers": {
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer ${GITHUB_TOKEN}"
      }
    }
  }
}
```
