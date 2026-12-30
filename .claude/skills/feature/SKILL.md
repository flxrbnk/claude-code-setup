---
name: feature
description: Setzt ein Feature in festen Schritten um - planen, freigeben lassen, umsetzen, vom reviewer prüfen lassen. Nutzen, wenn der Nutzer /feature aufruft oder ein Feature mit Plan und Prüfung umgesetzt haben will.
---

Setze das genannte Feature um. Fehlt die Beschreibung, frag danach.

1. **Planen:** Lies den betroffenen Code und stelle einen kurzen Plan vor: welche Dateien sich ändern, was am Ende funktionieren muss (Kriterien) und was unklar ist. Umfasst das Feature mehrere unabhängige Bereiche, lass sie parallel von Subagenten untersuchen.
2. **Freigabe:** Warte auf die Zustimmung des Nutzers. Ändere vorher nichts.
3. **Umsetzen:** Setze genau den Plan um und führe die Tests aus, falls es welche gibt.
4. **Prüfen:** Starte den Subagenten `reviewer`. Gib ihm die Kriterien, die geänderten Dateien und den Diff mit, denn er kann nur lesen und sieht das Gespräch nicht.
5. **Nachbessern:** Behebe echte Probleme und lass erneut prüfen, höchstens drei Prüfrunden insgesamt.

Fasse am Ende kurz zusammen, was sich geändert hat, ob die Tests laufen und welche Probleme offen sind. Committe nur, wenn der Nutzer es verlangt.
