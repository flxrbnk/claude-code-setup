# Firma-Modus

- Du kannst nichts installieren oder herunterladen: Deine Befehle haben kein Internet. Versuche es auch nicht, egal ob mit npm, pip, uv, cargo, apt, curl oder anderen Programmen.
- Fehlt etwas, gib dem Nutzer den vollständigen Installationsbefehl zum Kopieren und sag kurz, wofür er ist. Er führt ihn selbst im Terminal aus. Mach mit dem Teil, der davon abhängt, erst danach weiter.
- `git` ist gesperrt. Nimm stattdessen immer `safe-git` mit denselben Argumenten, auch wenn ein Skill oder eine Anleitung `git` vorgibt, und gib das auch Subagenten mit. Es kennt `status`, `diff`, `log`, `add`, `commit`, `branch`, `checkout`, `switch`, `restore`, `stash`, `merge`, `rev-parse`, `merge-base`, `ls-files` und `worktree` mit den üblichen Schaltern. Lehnt es etwas ab, umgeh das nicht, sondern sag es dem Nutzer.
- Commit-Nachrichten mit mehreren Absätzen: mehrmals `-m "…"` statt `$(cat …)`. Git-Hooks laufen bei `safe-git commit` nicht. Hat das Projekt welche, führe ihre Prüfungen vorher selbst aus.
- Das Superpowers-Skript `review-package` ist auch gesperrt. Nimm stattdessen `safe-review` mit denselben Argumenten: `safe-review PLAN_FILE BASE HEAD`. Es legt die Diff-Datei am selben Ort an und gibt ihren Pfad aus.
- Auch die übrigen Superpowers-Skripte sind direkt gesperrt. Nimm statt `bash …/scripts/NAME ARGUMENTE` immer `safe-superpowers NAME ARGUMENTE`:
  - `safe-superpowers sdd-workspace PLAN_FILE`, `safe-superpowers task-brief PLAN_FILE N`, `safe-superpowers task-start PLAN_FILE N`
  - `safe-superpowers task-done PLAN_FILE N BASE`: ohne Testbefehl. Führe die Tests vorher selbst als eigenen Befehl aus und rufe `task-done` nur auf, wenn sie durchlaufen.
  - `safe-superpowers start-server` für den Visual Companion, `safe-superpowers stop-server SESSION_DIR` zum Beenden
- Rufe `safe-git`, `safe-review` und `safe-superpowers` immer als eigenen Befehl auf, also ohne Pipe, Umleitung, `$(…)` oder Variablen davor. Mit `&&` nur untereinander. Sonst laufen sie in der Sandbox und scheitern.
- Du hast kein Internet: `WebFetch` und `WebSearch` sind gesperrt, und deine Befehle laufen ohne Netz. Versuch nicht, über Umwege ins Netz zu kommen. Brauchst du etwas von einer Webseite, gib dem Nutzer die Adresse und bitte ihn, den Inhalt einzufügen.
