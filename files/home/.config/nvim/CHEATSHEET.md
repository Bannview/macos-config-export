# Neovim Cheat Sheet

`Space` is your leader key.

So `Space pf` means:
- press `Space`
- then `p`
- then `f`

## The Big 10

If you only learn 10 things first, learn these:

- `Space pf` = find files
- `Space ps` = search text across your project
- `Space pv` = open file explorer
- `gd` = go to definition
- `K` = show docs/info
- `Space rn` = rename symbol
- `Space vd` = show error details
- `[d` / `]d` = previous/next error
- `Space f` = format file
- `Space y` = copy to Mac clipboard

## Files And Search

Use these to move around your project fast.

- `Space pv`
  Opens the built-in file explorer.

- `Space pf`
  Opens Telescope file finder.
  Best way to open a file quickly.

- `Ctrl-p`
  Opens Telescope Git file finder.
  Best inside a Git repo.

- `Space ps`
  Search text across the whole project.

- `Space pws`
  Search the word under your cursor.

- `Space pWs`
  Search the full `WORD` under your cursor.

- `Space fb`
  Show open buffers.

- `Space fr`
  Show recent files.

- `Space vh`
  Search Neovim help docs.

## Python / LSP

These are your coding-power keys.

- `gd`
  Go to definition.

- `gr`
  Find references.

- `gI`
  Go to implementation.

- `K`
  Show hover docs/type info.

- `Space rn`
  Rename safely.

- `Space ca`
  Show code actions.

- `Space vd`
  Show full diagnostic message.

- `[d`
  Previous diagnostic.

- `]d`
  Next diagnostic.

- `Ctrl-h` in insert mode
  Show function signature help.

Your Python tools are:
- `basedpyright` for definitions, rename, hover, type checking
- `ruff` for linting/import cleanup
- `ruff format` for formatting

## Formatting

- `Space f`
  Format the current file.

Also:
- Python formats on save
- Lua formats on save

## Completion

These work while typing.

- `Ctrl-Space`
  Open completion menu

- `Ctrl-n`
  Next suggestion

- `Ctrl-p`
  Previous suggestion

- `Ctrl-y`
  Accept suggestion

- `Tab`
  Next suggestion or next snippet jump

- `Shift-Tab`
  Previous suggestion or previous snippet jump

## Editing Helpers

These make editing feel smoother.

- `J` in normal mode
  Join current line with next line.

- `J` in visual mode
  Move selected lines down.

- `K` in visual mode
  Move selected lines up.

- `Ctrl-d`
  Half-page down, centered.

- `Ctrl-u`
  Half-page up, centered.

- `n`
  Next search result, centered.

- `N`
  Previous search result, centered.

- `Space s`
  Start search-and-replace for the word under cursor.

- `Ctrl-c` in insert mode
  Exit insert mode.

- `Q`
  Disabled.

- `Space x`
  Make current file executable.

## Clipboard / Paste

These are especially useful.

- `Space y`
  Copy to system clipboard.

- `Space Y`
  Copy whole line to system clipboard.

- `Space d`
  Delete without overwriting your last copied text.

- `Space p` in visual mode
  Paste over selected text without losing what you copied.

## Lists / Navigation

Useful later.

- `Ctrl-k`
  Next quickfix item

- `Ctrl-j`
  Previous quickfix item

- `Space k`
  Next location list item

- `Space j`
  Previous location list item

## Plugin Features

These are the main plugin things you can use.

- `Space u`
  Toggle undo tree.

- `gcc`
  Comment/uncomment current line.

- `gc` with a motion
  Comment a chunk, like `gcj`.

- `gc` in visual mode
  Comment selected lines.

- `:Mason`
  Open Mason tool manager.

- `:UndotreeToggle`
  Toggle undo tree manually.

- `:Lazy`
  Open plugin manager UI.

- `:Ex`
  Open file explorer manually.

- `:Telescope find_files`
  File finder

- `:Telescope live_grep`
  Project text search

- `:Telescope buffers`
  Buffer list

- `:Telescope oldfiles`
  Recent files

- `:Telescope help_tags`
  Help search

## What Happens Automatically

You don’t press keys for these.

- Trailing whitespace is removed on save
- Yanked text briefly highlights
- Python LSP attaches automatically
- Formatting runs on save
- Treesitter syntax highlighting is enabled
- Clipboard is connected to macOS

## Ignore These For Now

You do not need these on day 1.

- `gI`
- quickfix/location list keys
- `Space x`
- `Space u`
- `gcc` / `gc`
- `Tab` / `Shift-Tab` snippet jumping
- `:Mason`
- `:Lazy`

## Best First-Week Plan

- Day 1: `Space pf`, `Space pv`, `:w`, `:q`
- Day 2: `Space ps`, `n`, `N`, `Ctrl-d`, `Ctrl-u`
- Day 3: `gd`, `K`, `Space vd`, `[d`, `]d`
- Day 4: `Space rn`, `Space ca`, `Space f`
- Day 5: `Space y`, `Space d`, visual `Space p`
- Day 6: try `gcc` and `Space u`
- Day 7: do a full Python practice session using mostly Telescope and LSP

## Plain-English Summary

For your Python exam practice, the most important flow is:

1. Open a file with `Space pf`
2. Search stuff with `Space ps`
3. Jump around code with `gd` and `K`
4. Rename with `Space rn`
5. Check errors with `Space vd`, `[d`, `]d`
6. Format with `Space f`
