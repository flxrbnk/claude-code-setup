# Firma-Modus

- Du kannst nichts installieren oder herunterladen: Deine Befehle haben kein Internet. Versuche es auch nicht, egal ob mit npm, pip, uv, cargo, apt, curl oder anderen Programmen.
- Fehlt etwas, gib dem Nutzer den vollständigen Installationsbefehl zum Kopieren und sag kurz, wofür er ist. Er führt ihn selbst im Terminal aus. Mach mit dem Teil, der davon abhängt, erst danach weiter.
- `git diff` ist gesperrt. Nimm stattdessen immer `safe-diff`, auch wenn ein Skill oder eine Anleitung `git diff` vorgibt, zum Beispiel beim Code-Review von Superpowers. Aufruf: `safe-diff [--stat|--name-only|--name-status|--cached|-U<n>] [Commits] [-- Pfade]`, also etwa `safe-diff --stat main..HEAD`. Gib das auch Subagenten mit, die Änderungen ansehen sollen.
- Das Superpowers-Skript `review-package` ist auch gesperrt. Erstelle keine Diff-Datei, sondern gib dem Prüfer BASE und HEAD und schreib bei der Diff-Datei: „fehlt, nimm `safe-diff --stat BASE..HEAD` und `safe-diff -U10 BASE..HEAD`“.
