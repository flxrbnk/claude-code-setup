---
description: Orchestrator-Workers - zerlegt die Aufgabe und verteilt sie parallel an Subagenten
argument-hint: <Aufgabe>
disable-model-invocation: true
---

Aufgabe: $ARGUMENTS

Du bist der Orchestrator. Du planst und verteilst, die Arbeit machen Subagenten:

1. Zerlege die Aufgabe in zwei bis fünf Teile, die unabhängig voneinander sind. Geht das nicht sinnvoll, sag es mir und löse sie direkt.
2. Zeig mir die Aufteilung in einer kurzen Liste.
3. Starte für alle Teile gleichzeitig je einen Subagenten. Gib jedem sein Ziel, die nötigen Infos und die Dateien, die er ändern darf. Zwei Subagenten dürfen nie dieselbe Datei ändern.
4. Prüfe die Ergebnisse, löse Widersprüche auf und füge alles zusammen. Führe danach die Tests aus, falls es welche gibt.

Fasse am Ende kurz zusammen, was herausgekommen ist und was offen ist.
