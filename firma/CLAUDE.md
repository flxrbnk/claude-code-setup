# Firma-Modus

- Du kannst nichts installieren oder herunterladen: Deine Befehle haben kein Internet. Versuche es auch nicht, egal ob mit npm, pip, uv, cargo, apt, curl oder anderen Programmen.
- Fehlt etwas, gib dem Nutzer den vollständigen Installationsbefehl zum Kopieren und sag kurz, wofür er ist. Er führt ihn selbst im Terminal aus. Mach mit dem Teil, der davon abhängt, erst danach weiter.
- `git diff` ist gesperrt. Nimm stattdessen immer `safe-diff`, auch wenn ein Skill oder eine Anleitung `git diff` vorgibt, zum Beispiel beim Code-Review von Superpowers. Aufruf: `safe-diff [--stat|--name-only|--name-status|--cached|-U<n>] [Commits] [-- Pfade]`, also etwa `safe-diff --stat main..HEAD`. Gib das auch Subagenten mit, die Änderungen ansehen sollen.
- Das Superpowers-Skript `review-package` ist auch gesperrt. Nimm stattdessen `safe-review` mit denselben Argumenten: `safe-review PLAN_FILE BASE HEAD`. Es legt die Diff-Datei am selben Ort an und gibt ihren Pfad aus.
- Auch die übrigen Superpowers-Skripte sind direkt gesperrt. Nimm statt `bash …/scripts/NAME ARGUMENTE` immer `safe-superpowers NAME ARGUMENTE`:
  - `safe-superpowers sdd-workspace PLAN_FILE`, `safe-superpowers task-brief PLAN_FILE N`, `safe-superpowers task-start PLAN_FILE N`
  - `safe-superpowers task-done PLAN_FILE N BASE`: ohne Testbefehl. Führe die Tests vorher selbst als eigenen Befehl aus und rufe `task-done` nur auf, wenn sie durchlaufen.
  - `safe-superpowers start-server` für den Visual Companion, `safe-superpowers stop-server SESSION_DIR` zum Beenden
- Rufe `safe-diff`, `safe-review` und `safe-superpowers` immer als eigenen Befehl auf, also ohne `&&`, `;`, Pipe, Umleitung oder Variablen davor. Sonst laufen sie in der Sandbox und scheitern.
