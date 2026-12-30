---
description: Handoff - gibt die Aufgabe an den passenden Spezialisten ab
argument-hint: <Aufgabe>
disable-model-invocation: true
---

Aufgabe: $ARGUMENTS

Löse die Aufgabe nicht selbst, sondern gib sie ab:

1. Entscheide, welcher Spezialist am besten passt. Nimm einen vorhandenen Subagenten, wenn seine Beschreibung passt, sonst einen allgemeinen mit klarer Rolle, zum Beispiel „Datenbank-Experte“.
2. Sag mir in einem Satz, an wen du abgibst und warum.
3. Übergib ihm die ganze Aufgabe mit allem, was er wissen muss, denn er sieht das Gespräch nicht. Er soll sie selbst fertig lösen oder melden, welcher andere Spezialist übernehmen soll und was schon erledigt ist.
4. Meldet er einen anderen Spezialisten, gib mit dem Zwischenstand an diesen weiter, höchstens dreimal insgesamt.

Gib mir am Ende das Ergebnis und nenne, wer es gelöst hat.
