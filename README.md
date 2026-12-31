# claude-code-setup

`setup.sh` installiert Claude Code, eine feste Auswahl an Skills und Einstellungen.

```bash
git clone https://github.com/flxrbnk/claude-code-setup.git
```

## Nützliche Befehle

| Befehl | Erklärung |
|---|---|
| `/clear` | Neues Gespräch mit leerem Kontext, spart Kontingent bei jeder neuen Aufgabe |
| `/context` | Zeigt, wie viel Platz Skills, Tools und Verlauf im Kontextfenster belegen |
| `/context all` | Zeigt zusätzlich jeden Skill einzeln, mit den Tokens für seine Beschreibung |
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
