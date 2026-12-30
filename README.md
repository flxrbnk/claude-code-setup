# claude-code-setup

Grundgerüst für Projekte mit Claude Code im Terminal.

## Einrichten

1. Claude Code installieren:
   - macOS / Linux: `curl -fsSL https://claude.ai/install.sh | bash`
   - Windows (PowerShell): `irm https://claude.ai/install.ps1 | iex`
2. Optional für den GitHub-MCP-Server: Umgebungsvariable `GITHUB_TOKEN` setzen.
3. In diesem Ordner `claude` starten, anmelden und den Ordner bestätigen.
4. In `CLAUDE.md` Projektbeschreibung und Befehle eintragen.

## Aufbau

| Datei | Zweck |
|---|---|
| `CLAUDE.md` | Regeln, die in jeder Sitzung gelten |
| `.claude/settings.json` | Rechte: was erlaubt, nachgefragt oder verboten ist |
| `.claude/skills/bug-melden/` | Skill, Aufruf mit `/bug-melden` |
| `.claude/skills/test-skill/` | Test-Skill, Aufruf mit `/test-skill` |
| `.claude/agents/reviewer.md` | Subagent, der nur lesen darf |
| `.mcp.json` | MCP-Server (GitHub) |

## Prüfen

In Claude Code zeigen `/permissions`, `/mcp` und `/skills`, was geladen wurde.
