# claude-code-setup

Eigene Skills für Claude Code, als Plugin in jedem Projekt nutzbar.

## Installieren

In Claude Code einmalig:

```
/plugin marketplace add flxrbnk/claude-code-setup
/plugin install dev-setup@flxrbnk
```

## Skills

| Skill | Zweck |
|---|---|
| `/dev-setup:skills-auflisten` | Listet alle verfügbaren Skills auf |

Direkt in diesem Repo entfällt der Zusatz `dev-setup:`.

## Neuer Skill

`.claude/skills/<name>/SKILL.md` anlegen und pushen, er wird automatisch gefunden.

## Aktualisieren

Im Terminal, danach Claude Code neu starten:

```bash
claude plugin marketplace update flxrbnk
claude plugin update dev-setup@flxrbnk
```
