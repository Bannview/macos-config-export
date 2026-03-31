# Neovim Setup Progress

## Goal
- Build a clean personal Neovim config inspired by ThePrimeagen's workflow.
- Optimize v1 for Python study and exam practice.
- Keep the layout understandable so new languages can be added later.

## Implemented
- [x] Installed Neovim and Node via Homebrew.
- [x] Added a modular `lazy.nvim` config under `~/.config/nvim`.
- [x] Kept Prime-style movement, search-centering, clipboard, and replace keymaps.
- [x] Added Telescope, Treesitter, Mason, LSP, completion, formatting, theme, comments, undo tree, and basic Git signs.
- [x] Configured Python-first tooling with `basedpyright`, `ruff`, and `ruff_format`.

## Verification Checklist
- [x] `nvim` launches cleanly with no startup errors.
- [x] Plugins and Mason tools bootstrap successfully.
- [x] Telescope file search and grep prerequisites work.
- [x] Treesitter parsers install and Python parser is available.
- [x] Python LSP attaches with `basedpyright` and `ruff`.
- [x] `<leader>f` formats Python files.

## Deferred
- [ ] Test runner integration.
- [ ] In-editor debugging / DAP.
- [ ] Tmux-specific workflow bindings.
- [ ] AI/editor assistant plugins.
- [ ] Additional language-specific modules beyond Python.

## Key Reminders
- Leader key: `Space`
- Search: `<leader>pf`, `<leader>ps`, `<leader>pws`, `<C-p>`
- LSP: `gd`, `gr`, `gI`, `K`, `<leader>rn`, `<leader>ca`, `<leader>vd`, `[d`, `]d`
- Editing: `<leader>y`, `<leader>d`, `<leader>f`
- First startup may download Treesitter parsers in the background.
