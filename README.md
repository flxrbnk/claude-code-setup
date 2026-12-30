# claude-code-setup

Ein Skript, das Claude Code und eine feste Auswahl an Plugins installiert.

## Benutzen

Voraussetzungen: Node.js (ponytail) und [uv](https://docs.astral.sh/uv/) (graphify).

1. Repo einmal pro Rechner klonen: `git clone https://github.com/flxrbnk/claude-code-setup.git`
2. Im Terminal in das Projekt wechseln, das die Plugins bekommen soll, und das Skript starten:

   ```bash
   /pfad/zu/claude-code-setup/setup.sh
   ```

3. Claude Code mit `claude` neu starten, beim ersten Mal anmelden.

`setup.sh` installiert Claude Code, falls es fehlt (macOS / Linux), und diese Plugins: superpowers, mattpocock-skills, document-skills, ponytail, ui-ux-pro-max, graphify und impeccable. Es trägt sie auch in die `.claude/settings.json` des Projekts ein. Der Eintrag allein schaltet sie nur ein, heruntergeladen werden sie erst durch das Skript.

Weitere Plugins im Skript unter `plugins` ergänzen, die Quelle unter `marketplaces`.

## Claude Code von Hand installieren

- macOS / Linux: `curl -fsSL https://claude.ai/install.sh | bash`
- Windows (PowerShell): `irm https://claude.ai/install.ps1 | iex`

## Aufbau

| Datei | Zweck |
|---|---|
| `setup.sh` | Installiert Claude Code und die Plugins im aktuellen Projekt |
| `.claude/settings.json` | Rechte und eingeschaltete Plugins, gilt nur in diesem Repo |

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

## Prüfen

In Claude Code zeigen `/permissions`, `/mcp` und `/skills`, was geladen wurde.
