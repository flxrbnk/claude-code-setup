# claude-code-setup

Ein Skript, das Claude Code, eine feste Auswahl an Plugins und eigene Befehle installiert.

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

## Eigene Befehle

`setup.sh` kopiert die Befehle aus `commands/` nach `~/.claude/commands/`, sie gelten dann in allen Projekten. Nach einer Änderung das Skript erneut starten.

| Befehl | Muster | Wofür |
|---|---|---|
| `/team-sequential <Aufgabe>` | Sequential | Feste Schritte nacheinander: Analyse, Plan, Umsetzung, Test |
| `/team-handoff <Aufgabe>` | Handoff | Abgabe an einen passenden Spezialisten |
| `/team-orchestrator <Aufgabe>` | Orchestrator-Workers | Aufgabe zerlegen und parallel bearbeiten |
| `/team-verifier <Aufgabe>` | Generator-Verifier | Einer baut, einer prüft, höchstens drei Runden |
| `/team-groupchat <Frage>` | Group Chat | Rollen diskutieren eine Entscheidung, teuer |
| `/team-blackboard <Aufgabe>` | Blackboard | Team arbeitet über die Datei `blackboard.md` |

Die Befehle startest nur du, Claude ruft sie nicht von selbst auf.

## Nützliche Befehle

In Claude Code eingeben. `/` zeigt alle verfügbaren Befehle.

**Überblick**

| Befehl | Erklärung |
|---|---|
| `/context` | Zeigt, wie viel Platz Skills, Tools und Verlauf im Kontextfenster belegen |
| `/usage` | Zeigt, wie viel vom Kontingent verbraucht ist |
| `/skills` | Listet die geladenen Skills auf |
| `/plugin` | Plugins ansehen, ein- und ausschalten, installieren |
| `/reload-plugins` | Übernimmt Änderungen an Plugins ohne Neustart |
| `/hooks` | Zeigt die eingerichteten Hooks |
| `/mcp` | MCP-Server ansehen und verbinden |
| `/permissions` | Rechte ansehen und ändern |
| `/doctor` | Sucht Fehler in der Einrichtung und schlägt Lösungen vor |

**Beim Arbeiten**

| Befehl | Erklärung |
|---|---|
| `/plan <Aufgabe>` | Claude plant erst, bevor es etwas ändert |
| `/diff` | Zeigt die bisherigen Änderungen |
| `/code-review` | Prüft die aktuellen Änderungen auf Fehler |
| `/rewind` | Setzt Gespräch oder Code auf einen früheren Stand zurück |
| `/btw <Frage>` | Zwischenfrage, die nicht im Verlauf landet |
| `/tasks` | Zeigt Hintergrundaufgaben und Subagenten |
| `/init` | Legt eine `CLAUDE.md` für das Projekt an |

**Kontingent sparen**

| Befehl | Erklärung |
|---|---|
| `/clear` | Neues Gespräch mit leerem Kontext, sinnvoll bei jeder neuen Aufgabe |
| `/compact` | Fasst den Verlauf zusammen und macht Platz |
| `/resume` | Setzt ein früheres Gespräch fort |
| `/model` | Wechselt das Modell |
| `/effort` | Stellt ein, wie gründlich Claude nachdenkt |

**Aus den Plugins**

| Befehl | Erklärung |
|---|---|
| `/superpowers:brainstorming <Idee>` | Klärt die Idee und startet den Ablauf Design, Plan, Umsetzung |
| `/mattpocock-skills:grill-me` | Interview, das Lücken im Plan findet |
| `/mattpocock-skills:ask-matt` | Sagt, welcher Skill von Matt Pocock gerade passt |
| `/ponytail:ponytail off` | Schaltet Ponytail für die Sitzung ab, `lite`, `full` und `ultra` stellen die Stärke ein |
| `/ponytail:ponytail-review` | Prüft eine Änderung, auch auf unnötigen Code |
| `/graphify:graphify .` | Baut eine Übersicht des Projekts |
| `/impeccable:impeccable audit` | Prüft das Design eines Frontends |

## Claude Code von Hand installieren

- macOS / Linux: `curl -fsSL https://claude.ai/install.sh | bash`
- Windows (PowerShell): `irm https://claude.ai/install.ps1 | iex`

## Aufbau

| Datei | Zweck |
|---|---|
| `setup.sh` | Installiert Claude Code, die Plugins im aktuellen Projekt und die eigenen Befehle |
| `commands/` | Eigene Befehle für Multi-Agent-Abläufe |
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
