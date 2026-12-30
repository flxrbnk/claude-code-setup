---
description: Generator-Verifier - einer baut, ein anderer prüft, bis es passt
argument-hint: <Aufgabe>
disable-model-invocation: true
---

Aufgabe: $ARGUMENTS

1. **Kriterien:** Lege drei bis fünf prüfbare Kriterien fest, an denen man erkennt, dass die Aufgabe gelöst ist. Zeig sie mir.
2. **Generator:** Ein Subagent löst die Aufgabe anhand der Kriterien.
3. **Verifier:** Ein neuer Subagent prüft das Ergebnis gegen jedes Kriterium und führt die Tests aus, falls es welche gibt. Er ändert nichts, nennt für jedes Kriterium „erfüllt“ oder „nicht erfüllt“ und begründet es mit Datei und Zeile oder Testausgabe.
4. **Schleife:** Ist etwas nicht erfüllt, geht die Kritik an den Generator zurück und danach wird neu geprüft. Höchstens drei Prüfrunden.

Subagenten sehen das Gespräch nicht, gib ihnen also Aufgabe, Kriterien und geänderte Dateien mit.

Zeig mir am Ende die Kriterien mit Ergebnis und sag ehrlich, was nach der letzten Runde noch nicht erfüllt ist.
