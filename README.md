# claude-code-setup

Skills und Subagenten für Claude Code, als Plugin in jedem Projekt nutzbar.

## In anderen Projekten nutzen

In Claude Code einmalig:

```
/plugin marketplace add flxrbnk/claude-code-setup
/plugin install dev-setup@flxrbnk
```

Danach gibt es `/dev-setup:feature`, `/dev-setup:skills-auflisten`, `/dev-setup:sprachpartner` und den Subagenten `dev-setup:reviewer`.

Neuen Stand holen (im Terminal, danach Claude Code neu starten):

```bash
claude plugin marketplace update flxrbnk
claude plugin update dev-setup@flxrbnk
```

`CLAUDE.md` und `.claude/settings.json` gehören nicht zum Plugin und gelten nur in diesem Repo.

## Fremde Plugins

`setup.sh` installiert diese Plugins: superpowers, mattpocock-skills, document-skills, ponytail, andrej-karpathy-skills, ui-ux-pro-max, graphify, caveman, agent-skills, understand-anything, impeccable und ecc.

Voraussetzungen: Node.js (mehrere Plugins) und [uv](https://docs.astral.sh/uv/) (graphify).

ECC belegt mit Abstand den meisten Kontext (rund 35.000 von 45.000 Tokens pro Sitzung) und wird ohne seine Hooks installiert. Abschalten im Projekt: `claude plugin disable ecc@ecc --scope project`.

Im Terminal im Ordner des Projekts starten, das sie bekommen soll:

```bash
/pfad/zu/claude-code-setup/setup.sh
```

Das Skript trägt die Plugins auch in die `.claude/settings.json` des Projekts ein. Der Eintrag allein schaltet sie nur ein, heruntergeladen werden sie erst durch das Skript. Weitere Plugins im Skript unter `plugins` ergänzen, die Quelle unter `marketplaces`.

## Erweitern

- Neuer Skill: `.claude/skills/<name>/SKILL.md` anlegen, wird automatisch gefunden.
- Neuer Subagent: Datei in `.claude/agents/` anlegen und in `.claude-plugin/plugin.json` unter `agents` eintragen.

## Einrichten

1. Claude Code installieren:
   - macOS / Linux: `curl -fsSL https://claude.ai/install.sh | bash`
   - Windows (PowerShell): `irm https://claude.ai/install.ps1 | iex`
2. In diesem Ordner `claude` starten, anmelden und den Ordner bestätigen.
3. In `CLAUDE.md` Projektbeschreibung und Befehle eintragen.

## Aufbau

| Datei | Zweck |
|---|---|
| `CLAUDE.md` | Regeln, die in jeder Sitzung gelten |
| `.claude/settings.json` | Rechte und eingeschaltete Plugins |
| `setup.sh` | Installiert fremde Plugins im aktuellen Projekt |
| `.claude/skills/feature/` | Feature planen, freigeben, umsetzen und prüfen lassen, Aufruf mit `/feature <Beschreibung>` |
| `.claude/skills/skills-auflisten/` | Skill, der alle Skills auflistet, Aufruf mit `/skills-auflisten` |
| `.claude/skills/sprachpartner/` | Dialogpartner in einer Fremdsprache, Aufruf mit `/sprachpartner` |
| `.claude/agents/reviewer.md` | Subagent, der nur lesen darf |
| `.claude-plugin/` | Macht das Repo zum installierbaren Plugin |

## MCP-Server

MCP-Server gehören nicht zum Plugin, sondern werden pro Projekt eingerichtet. Für GitHub im jeweiligen Projekt eine `.mcp.json` anlegen und `GITHUB_TOKEN` als Umgebungsvariable setzen:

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
