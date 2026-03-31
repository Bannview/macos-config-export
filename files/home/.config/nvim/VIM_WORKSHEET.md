# Vim / Neovim Practice Worksheet

This worksheet is designed for your current Neovim setup.
It follows the commands you already have configured, not random Vim shortcuts from the internet.

Use this like a workbook:
- work through it in order
- tick things off as you finish them
- repeat any section that still feels awkward

`Space` is your leader key.

## How To Use This Worksheet

- Open this file in Neovim.
- Keep a second practice file open for testing commands.
- Do not worry about speed at first.
- Aim for accuracy, then comfort, then speed.

Suggested daily routine:
- 10 minutes: one old section you already covered
- 10 minutes: one new section
- 5 minutes: freestyle practice in a real file

## Section 1: Modes

Goal: understand what mode you are in.

- [ ] Press `i` to enter insert mode.
- [ ] Type a short sentence.
- [ ] Press `Esc` to return to normal mode.
- [ ] Press `a` and type more text.
- [ ] Press `Esc` again.
- [ ] Press `o` to open a new line below and type text.
- [ ] Press `Esc` again.

Checkpoint:
- Insert mode = typing mode
- Normal mode = command/navigation mode

Mini drill:
- Repeat `i`, type `hello`, `Esc` five times.

## Section 2: Saving And Quitting

Goal: stop getting stuck in the editor.

- [ ] Save with `:w`
- [ ] Quit with `:q`
- [ ] Save and quit with `:wq`

Mini drill:
- Open a throwaway file.
- [ ] Add one line, save it, and quit.
- [ ] Reopen it and confirm your text is still there.

## Section 3: Basic Movement

Goal: move without reaching for the mouse.

- [ ] Move left with `h`
- [ ] Move down with `j`
- [ ] Move up with `k`
- [ ] Move right with `l`
- [ ] Jump by word with `w`
- [ ] Jump back by word with `b`
- [ ] Jump to end of word with `e`
- [ ] Jump to start of line with `0`
- [ ] Jump to end of line with `$`

Mini drill:
- Put your cursor at the start of a long line.
- [ ] Reach the end using only keyboard movement.
- [ ] Return to the beginning.

## Section 4: Scrolling And Search Navigation

Goal: move around larger files without losing your place.

- [ ] Move half a page down with `Ctrl-d`
- [ ] Move half a page up with `Ctrl-u`
- [ ] Search for a word with `/word`
- [ ] Jump to next match with `n`
- [ ] Jump to previous match with `N`

Note:
- In your config, `Ctrl-d`, `Ctrl-u`, `n`, and `N` keep the screen centered.

Mini drill:
- Search for a word that appears many times.
- [ ] Move through at least five matches with `n`.
- [ ] Move back through at least three with `N`.

## Section 5: Editing Text

Goal: make small edits confidently.

- [ ] Delete one character with `x`
- [ ] Delete a word with `dw`
- [ ] Delete to end of line with `D`
- [ ] Undo with `u`
- [ ] Redo with `Ctrl-r`
- [ ] Join two lines with `J`

Mini drill:
- Create three short lines.
- [ ] Use `J` to join two of them.
- [ ] Undo it.
- [ ] Redo it.

## Section 6: Copy, Delete, And Paste

Goal: understand yanking, deleting, and your clipboard helpers.

- [ ] Copy a line with `yy`
- [ ] Paste below with `p`
- [ ] Delete a line with `dd`
- [ ] Copy to system clipboard with `Space y`
- [ ] Copy a whole line to system clipboard with `Space Y`
- [ ] Delete without overwriting what you copied with `Space d`

Important idea:
- Normal delete commands often replace what you copied.
- Your `Space d` mapping deletes text without destroying your last yank.

Mini drill:
- Copy one useful line.
- [ ] Delete a different word using `Space d`
- [ ] Paste your original copied line and confirm it was preserved

## Section 7: Visual Mode

Goal: select and manipulate text.

- [ ] Enter visual mode with `v`
- [ ] Select a few characters
- [ ] Delete the selection
- [ ] Recreate the text
- [ ] Select whole lines with `V`
- [ ] Move selected lines down with `J`
- [ ] Move selected lines up with `K`
- [ ] Paste over selected text without losing your copied text with `Space p`

Mini drill:
- Make three lines: `apple`, `banana`, `carrot`
- [ ] Move `banana` below `carrot`
- [ ] Move it back again

## Section 8: Search And Replace

Goal: make repeated edits faster.

- [ ] Put your cursor on a word
- [ ] Press `Space s`
- [ ] Type a replacement
- [ ] Confirm the command and perform the replacement

What your mapping does:
- It starts a whole-file search-and-replace for the word under your cursor.

Mini drill:
- Make a file with the same variable name on several lines.
- [ ] Replace all occurrences using `Space s`

## Section 9: Files And Project Navigation

Goal: get comfortable moving around a project.

- [ ] Open the file explorer with `Space pv`
- [ ] Open file finder with `Space pf`
- [ ] Search project text with `Space ps`
- [ ] Search the word under cursor with `Space pws`
- [ ] Show open buffers with `Space fb`
- [ ] Show recent files with `Space fr`

Mini drill:
- In a project folder:
- [ ] Find one file with `Space pf`
- [ ] Search for a function name with `Space ps`
- [ ] Return to another open buffer

## Section 10: LSP And Python Coding Tools

Goal: use the editor to understand code, not just type it.

- [ ] Jump to definition with `gd`
- [ ] Find references with `gr`
- [ ] Jump to implementation with `gI`
- [ ] View docs/type info with `K`
- [ ] Rename a symbol with `Space rn`
- [ ] Open code actions with `Space ca`
- [ ] Show diagnostic details with `Space vd`
- [ ] Go to previous diagnostic with `[d`
- [ ] Go to next diagnostic with `]d`
- [ ] Show signature help in insert mode with `Ctrl-h`

Mini drill:
- Open a Python file with a function call.
- [ ] Use `gd` on a function or class
- [ ] Return and use `K`
- [ ] Rename something small with `Space rn`

## Section 11: Formatting

Goal: let the editor clean up code for you.

- [ ] Format the current file with `Space f`
- [ ] Save a Python file and notice formatting on save

Mini drill:
- Make a Python file messy on purpose.
- [ ] Run `Space f`
- [ ] Save the file

## Section 12: Comments And Undo Tree

Goal: use editor helpers that reduce fear while editing.

- [ ] Comment a line with `gcc`
- [ ] Uncomment it with `gcc`
- [ ] Comment a motion with `gc`
- [ ] Toggle the undo tree with `Space u`

Mini drill:
- Make two small edits.
- [ ] Open undo tree
- [ ] Move through undo history

## Section 13: Quickfix And Location Lists

Goal: navigate lists of results and errors.

- [ ] Jump to next quickfix item with `Ctrl-k`
- [ ] Jump to previous quickfix item with `Ctrl-j`
- [ ] Jump to next location list item with `Space k`
- [ ] Jump to previous location list item with `Space j`

You may not use these every day yet.
Still, it is worth knowing they exist.

## Section 14: Completion

Goal: get comfortable accepting suggestions while typing.

- [ ] Open completion with `Ctrl-Space`
- [ ] Move to next suggestion with `Ctrl-n`
- [ ] Move to previous suggestion with `Ctrl-p`
- [ ] Accept a suggestion with `Ctrl-y`
- [ ] Try `Tab` and `Shift-Tab` for selection or snippet jumping

Mini drill:
- In a Python file, start typing a known function or module name.
- [ ] Trigger completion and accept a suggestion

## Section 15: Real Workflow Drill

Goal: combine several commands in one short session.

Practice this in a real Python file:

- [ ] Open the file with `Space pf`
- [ ] Search for a function using `Space ps`
- [ ] Jump to its definition with `gd`
- [ ] Read docs with `K`
- [ ] Rename a symbol with `Space rn`
- [ ] Format with `Space f`
- [ ] Save with `:w`

Repeat this drill until it feels natural.

## Section 16: The Short List To Memorize First

If the full worksheet feels like too much, memorize these first:

- [ ] `i`
- [ ] `Esc`
- [ ] `:w`
- [ ] `:q`
- [ ] `h` `j` `k` `l`
- [ ] `w` `b`
- [ ] `yy`
- [ ] `dd`
- [ ] `p`
- [ ] `u`
- [ ] `Space pf`
- [ ] `Space ps`
- [ ] `gd`
- [ ] `K`
- [ ] `Space rn`
- [ ] `Space vd`
- [ ] `Space f`

## Section 17: Weekly Self-Test

Try this once a week without looking at the cheat sheet.

- [ ] Open a file
- [ ] Move by word
- [ ] Search for text
- [ ] Copy and paste a line
- [ ] Delete without overwriting your yank
- [ ] Replace a repeated word
- [ ] Jump to definition
- [ ] Read hover docs
- [ ] Rename a variable
- [ ] Format the file
- [ ] Save and quit

Score yourself:
- 0 to 5 completed = still learning basics
- 6 to 9 completed = building confidence
- 10 to 11 completed = workflow is sticking

## Notes

Write down commands that keep tripping you up:

- 
- 
- 

Write down commands that now feel easy:

- 
- 
- 
