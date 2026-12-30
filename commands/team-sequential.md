---
description: Sequential - Subagenten arbeiten nacheinander in fester Reihenfolge
argument-hint: <Aufgabe>
disable-model-invocation: true
---

Aufgabe: $ARGUMENTS

Bearbeite die Aufgabe mit Subagenten in genau dieser Reihenfolge, immer nur einer gleichzeitig:

1. **Analyse:** liest den betroffenen Code und beschreibt, was wichtig ist. Ändert nichts.
2. **Plan:** macht aus der Analyse einen kurzen Plan mit den betroffenen Dateien. Ändert nichts.
3. **Umsetzung:** setzt genau den Plan um.
4. **Test:** führt die Tests aus und prüft das Ergebnis gegen den Plan.

Gib jedem Subagenten die Aufgabe und das vollständige Ergebnis des vorherigen Schritts mit, denn er sieht das Gespräch nicht. Scheitert ein Schritt, hör auf und sag mir, woran es liegt.

Fasse am Ende kurz zusammen, was sich geändert hat.
