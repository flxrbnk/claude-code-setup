# Neovim-Config

Meine Neovim-Config auf Basis von [NvChad](https://nvchad.com), eingerichtet für Python, HTML, CSS und Lua.

```bash
./setup.sh
```

Das Skript im Hauptordner fragt (unter Linux mit apt), ob die Config installiert werden soll. Fehlt Neovim dafür oder ist es älter als 0.12, fragt es danach, ob Neovim installiert werden soll. Zur Config gehören:

- fehlende Systempakete wie `ripgrep`, `gcc` und `nodejs`
- die Dateien in `~/.config/nvim`, eine vorhandene wird vorher als `nvim.bak-<Datum>` gesichert
- die Plugins in den Versionen aus `lazy-lock.json`
- LSPs, Formatter, `debugpy` und die Treesitter-Parser

Für die Icons braucht das Terminal eine [Nerd Font](https://www.nerdfonts.com).

## Tasten

Leader ist die Leertaste. `<leader>ch` zeigt alle Tasten.

| Taste | Funktion |
|---|---|
| `jk` | Einfügemodus verlassen |
| `;` | Befehlszeile öffnen |
| `F5` | Debugger starten oder fortsetzen |
| `F10` / `F11` | Step over / Step into |
| `<leader>db` | Breakpoint setzen oder entfernen |
| `<leader>du` | Debugger-Ansicht ein- und ausblenden |
