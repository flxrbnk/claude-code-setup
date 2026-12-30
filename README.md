# claude-code-setup

Skills und Subagenten für Claude Code, als Plugin in jedem Projekt nutzbar.

## In anderen Projekten nutzen

In Claude Code einmalig:

```
/plugin marketplace add flxrbnk/claude-code-setup
/plugin install dev-setup@flxrbnk
```

Danach gibt es `/dev-setup:bug-melden`, `/dev-setup:test-skill` und den Subagenten `dev-setup:reviewer`.

Neuen Stand holen (im Terminal, danach Claude Code neu starten):

```bash
claude plugin marketplace update flxrbnk
claude plugin update dev-setup@flxrbnk
```

`CLAUDE.md` und `.claude/settings.json` gehören nicht zum Plugin und gelten nur in diesem Repo.

## Erweitern

- Neuer Skill: `.claude/skills/<name>/SKILL.md` anlegen, wird automatisch gefunden.
- Neuer Subagent: Datei in `.claude/agents/` anlegen und in `.claude-plugin/plugin.json` unter `agents` eintragen.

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
| `.mcp.json` | MCP-Server (GitHub), braucht `GITHUB_TOKEN` |
| `.claude-plugin/` | Macht das Repo zum installierbaren Plugin |

## Prüfen

In Claude Code zeigen `/permissions`, `/mcp` und `/skills`, was geladen wurde.
