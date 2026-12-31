# claude-code-setup

Ein Skript, das Claude Code und eine feste Auswahl an Plugins installiert.

## Benutzen

Voraussetzungen: Node.js (ponytail und `setup.sh`) und [uv](https://docs.astral.sh/uv/) (graphify).

Einmal pro Rechner im Terminal:

```bash
git clone https://github.com/flxrbnk/claude-code-setup.git
./claude-code-setup/setup.sh
```

Danach Claude Code mit `claude` neu starten, beim ersten Mal anmelden.

`setup.sh` installiert Claude Code, falls es fehlt (macOS / Linux), und diese Plugins: superpowers, mattpocock-skills, document-skills, ponytail, ui-ux-pro-max, graphify und impeccable. Sie gelten in allen Projekten auf dem Rechner. In einem einzelnen Projekt abschalten: `claude plugin disable <name> --scope local`.

Außerdem trägt es die Rechte aus `.claude/settings.json` in `~/.claude/settings.json` ein, vorhandene Einstellungen bleiben erhalten. Claude darf damit `git status`, `git diff` und `git log` ohne Nachfrage ausführen, fragt vor `git push` und liest keine `.env`-Dateien und nichts in den Ordnern `secrets/` und `certificates/`. Rechte, die hier entfernt werden, müssen dort von Hand gelöscht werden.

Zusätzlich schaltet es die [Sandbox](https://code.claude.com/docs/en/sandboxing) ein. Shell-Befehle von Claude kommen damit auch über Umwege wie `grep -r` oder eigene Skripte nicht an die gesperrten Dateien, schreiben nur im Projektordner und fragen vor neuen Internetadressen. Unter Linux installiert das Skript dafür `bubblewrap` und `socat` und fragt nach dem Passwort.

- Läuft die Sandbox? In Claude Code `/sandbox` eingeben. Fehlt etwas, steht dort der Grund.
- Fragt Claude, ob ein Befehl „unsandboxed“ laufen darf, gilt für diesen Befehl kein Schutz.
- `git add -A` kann in der Sandbox scheitern, einzelne Dateien hinzufügen geht.
- `docker` braucht eine Ausnahme unter `sandbox.excludedCommands` in `~/.claude/settings.json`.

Weitere Plugins im Skript unter `plugins` ergänzen, die Quelle unter `marketplaces`.

## Nützliche Befehle

| Befehl | Erklärung |
|---|---|
| `/context` | Zeigt, wie viel Platz Skills, Tools und Verlauf im Kontextfenster belegen |
| `/usage` | Zeigt, wie viel vom Kontingent verbraucht ist |
| `/plugin` | Plugins ansehen, ein- und ausschalten |
| `/skills` | Listet die geladenen Skills auf |
| `/hooks` | Zeigt die eingerichteten Hooks |
| `/clear` | Neues Gespräch mit leerem Kontext, spart Kontingent bei jeder neuen Aufgabe |
| `/compact` | Fasst den Verlauf zusammen und macht Platz |
| `/plan <Aufgabe>` | Claude plant erst, bevor es etwas ändert |
| `/rewind` | Setzt Gespräch oder Code auf einen früheren Stand zurück |
| `/superpowers:brainstorming <Idee>` | Klärt die Idee und startet den Ablauf Design, Plan, Umsetzung |
| `/mattpocock-skills:grill-me` | Interview, das Lücken im Plan findet |
| `/ponytail:ponytail off` | Schaltet Ponytail für die Sitzung ab |

## Claude Code von Hand installieren

- macOS / Linux: `curl -fsSL https://claude.ai/install.sh | bash`
- Windows (PowerShell): `irm https://claude.ai/install.ps1 | iex`

## Aufbau

| Datei | Zweck |
|---|---|
| `setup.sh` | Installiert Claude Code, Plugins, Rechte und Sandbox für den ganzen Rechner |
| `.claude/settings.json` | Rechte und Sandbox, die `setup.sh` für den ganzen Rechner übernimmt |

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
