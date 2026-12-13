# Neovim keymaps

`<Space>` is the leader key. "Mine" means set in this config, and the
**File** column says where. Everything else is built into Neovim 0.12.

Forgot a key? Press the start of it and wait half a second: a popup
(mini.clue, `plugins/clue.lua`) lists what can come next. It works after
`Space`, `g`, `[`, `]`, `Ctrl-w`, `z`, `'`, `` ` ``, `"` and `Ctrl-r`.

Tip: `:map <Space>f` lists every mapping starting with Space f, and
`:verbose map gh` shows where a key was set.

**Zed has the same Space keys** (`zed/keymap.json`): `Space w` / `W`, `e`,
`f f/g/w/b/s/S/d`, `g g/b/p/r/s` and `b n/p/d`. Not in Zed: `Space E`, `x`,
the `Space t` and `Space q` groups. Zed also has `Ctrl-d` / `Ctrl-u` centred
and visual `J` / `K`. If you add a key here, add it there too.

---

## My keys

### Insert mode

| Key  | What it does                         | File               |
|------|--------------------------------------|--------------------|
| `jk` | Leave insert mode (same as `<Esc>`)  | `config/keymaps.lua` |

### Save and quit

| Key        | What it does                                        | File               |
|------------|-----------------------------------------------------|--------------------|
| `<Space>w` | Save this file (only writes if something changed)   | `config/keymaps.lua` |
| `<Space>W` | Save all changed files                              | `config/keymaps.lua` |
| `<Space>x` | Save all changed files and quit Neovim              | `config/keymaps.lua` |

Built-in ones are under "Save and quit" in the built-in section below.

### Scrolling

| Key      | What it does                                   | File               |
|----------|------------------------------------------------|--------------------|
| `Ctrl-d` | Half a page down, cursor line centred          | `config/keymaps.lua` |
| `Ctrl-u` | Half a page up, cursor line centred            | `config/keymaps.lua` |

### Search and moving lines

| Key                | What it does                                              | File               |
|--------------------|-----------------------------------------------------------|--------------------|
| `Esc`              | Clear the search highlight                                | `config/keymaps.lua` |
| `J` (visual mode)  | Move the selected lines down (re-indents them)            | `config/keymaps.lua` |
| `K` (visual mode)  | Move the selected lines up                                | `config/keymaps.lua` |

These replace visual `J` (join lines; use `:join`) and visual `K` (look up docs).

### Tabs and buffers

| Key          | What it does               | File               |
|--------------|----------------------------|--------------------|
| `<Space>tc`  | New tab                    | `config/keymaps.lua` |
| `<Space>tn`  | Next tab                   | `config/keymaps.lua` |
| `<Space>tp`  | Previous tab               | `config/keymaps.lua` |
| `<Space>td`  | Close tab                  | `config/keymaps.lua` |
| `<Space>bn`  | Next buffer (open file)    | `config/keymaps.lua` |
| `<Space>bp`  | Previous buffer            | `config/keymaps.lua` |
| `<Space>bd`  | Close this buffer (asks to save if changed; closes its split too) | `config/keymaps.lua` |
| `<Space>fb`  | List open buffers and pick one (see Find)  | `config/search.lua` |

### File explorer (mini.files)

| Key         | What it does                                              | File               |
|-------------|-----------------------------------------------------------|--------------------|
| `<Space>e`  | Open / close the explorer at the file you're in           | `plugins/files.lua` |
| `<Space>E`  | Open / close the explorer at the project folder           | `plugins/files.lua` |

It opens in a floating window, folders as columns, with a preview on the right.

| Key inside   | What it does                                            |
|--------------|---------------------------------------------------------|
| `j` / `k`    | Down / up                                               |
| `l`          | Open the folder or file (explorer stays open)           |
| `Enter`      | Open the file and close the explorer                    |
| `h`          | Back up a folder                                        |
| `q`          | Close                                                   |
| `@`          | Jump to Neovim's current folder                         |
| `g?`         | Show every key                                          |

Changing files: edit the list like text, then press `=` to apply (it shows
what will change and asks first).

| To...        | Do this                                                 |
|--------------|---------------------------------------------------------|
| Rename       | Change the name                                         |
| Delete       | Delete the line (`dd`). Goes to `~/.local/share/nvim/mini.files/trash` |
| New file     | Type a new line, e.g. `notes.md`                        |
| New folder   | Type a new line ending in `/`, e.g. `drafts/`           |
| Move         | `dd` the line, go to another folder, `p`                |
| Copy         | `yy` the line, go to another folder, `p`                |

The old explorer (netrw) is still there as a side panel: `:Lexplore`.

### Find (Space f)

| Key         | What it does                                              | File               |
|-------------|-----------------------------------------------------------|--------------------|
| `<Space>ff` | Find a file by (fuzzy) name                               | `config/search.lua` |
| `<Space>fg` | Grep the project for a pattern → quickfix list            | `config/search.lua` |
| `<Space>fw` | Grep the project for the word under the cursor            | `config/search.lua` |
| `<Space>fb` | Switch to an open buffer (most recent first)              | `config/search.lua` |
| `<Space>fs` | Symbols in this file (functions, types...)                | `config/search.lua` |
| `<Space>fS` | Symbols across the project (asks for a name)              | `config/search.lua` |
| `<Space>fd` | Every error / warning from open files → quickfix list     | `config/search.lua` |

Find and grep skip `.git/`, `node_modules/` and anything in `.gitignore`.
`<Space>ff` doesn't run when Neovim is in your home folder (too many files):
open Neovim in a project, or `:cd` into one.

### Quickfix and location lists (Space q)

The quickfix list is the list that `<Space>fg`, `fw`, `fd` and `fS` fill.
The location list is the same idea, but per window (`<Space>fs` fills it).

| Key         | What it does                                          | File                 |
|-------------|-------------------------------------------------------|----------------------|
| `<Space>qq` | Open / close the quickfix list                        | `config/quickfix.lua` |
| `<Space>ql` | Open / close the location list                        | `config/quickfix.lua` |
| `<Space>qo` | Go back to an older list (Neovim keeps the last 10)   | `config/quickfix.lua` |
| `<Space>qn` | Go forward to a newer list                            | `config/quickfix.lua` |
| `<Space>qf` | Keep only items matching a pattern                    | `config/quickfix.lua` |
| `<Space>qF` | Remove items matching a pattern                       | `config/quickfix.lua` |

Inside the list window:

| Key     | What it does                     | File                 |
|---------|----------------------------------|----------------------|
| `Enter` | Jump to that item (built in)     |                      |
| `dd`    | Remove this item from the list   | `config/quickfix.lua` |
| `q`     | Close the list                   | `config/quickfix.lua` |

### Git (gitsigns, only in files tracked by git)

| Key         | What it does                                           | File                  |
|-------------|--------------------------------------------------------|-----------------------|
| `<Space>gg` | Open lazygit in a floating window (`q` closes it). Works in any file | `config/lazygit.lua` |
| `]c` / `[c` | Next / previous changed block                          | `plugins/gitsigns.lua` |
| `<Space>gp` | Preview what changed in this block (popup)             | `plugins/gitsigns.lua` |
| `<Space>gr` | Undo this block's changes (back to the last commit)    | `plugins/gitsigns.lua` |
| `<Space>gs` | Stage this block (`git add` for just this block)       | `plugins/gitsigns.lua` |
| `<Space>gb` | Who last changed this line, when, which commit         | `plugins/gitsigns.lua` |

### Code (LSP)

| Key  | What it does                                                    | File               |
|------|-----------------------------------------------------------------|--------------------|
| `gh` | Hover: type and docs in a popup (same as `K`). Press again to jump in, `q` to close. | `config/keymaps.lua` |

### Command line

| Key            | What it does                                              | File               |
|----------------|-----------------------------------------------------------|--------------------|
| `Up` / `Down`  | Command history, even while suggestions are showing       | `config/search.lua` |

---

## Built-in keys worth knowing

### Save and quit

| Key            | What it does                                                          |
|----------------|-----------------------------------------------------------------------|
| `ZZ`           | Save this file if it changed, then close the window (quits if it's the last one) |
| `ZQ`           | Close the window without saving                                       |
| `:w` / `:wa`   | Save this file / all files                                            |
| `:q` / `:qa`   | Close the window / quit Neovim (asks to save first, because `confirm` is on) |
| `:xa`          | Save all changed files and quit (same as `<Space>x`)                  |

### Code (LSP)

| Key           | What it does                                   |
|---------------|------------------------------------------------|
| `K`           | Hover (same as my `gh`)                        |
| `Ctrl-]`      | Go to definition (`Ctrl-o` to jump back)       |
| `grn`         | Rename everywhere                              |
| `gra`         | Code actions (quick fixes, imports...)         |
| `grr`         | References → quickfix list                     |
| `gri`         | Go to implementation                           |
| `grt`         | Go to type definition                          |
| `grx`         | Run the code lens on this line                 |
| `gO`          | Symbols in this file (same as `<Space>fs`)     |
| `Ctrl-s`      | Insert mode: show the function's parameters    |

### Diagnostics (errors and warnings)

| Key           | What it does                              |
|---------------|-------------------------------------------|
| `]d` / `[d`   | Next / previous diagnostic                |
| `]D` / `[D`   | Last / first diagnostic in the file       |
| `Ctrl-w d`    | Show the full message under the cursor    |

### Completion (insert mode)

The menu opens by itself as you type.

| Key        | What it does                                   |
|------------|------------------------------------------------|
| `Ctrl-n`   | Next item                                      |
| `Ctrl-p`   | Previous item                                  |
| `Ctrl-y`   | Accept the item                                |
| `Ctrl-e`   | Close the menu                                 |
| `Tab` / `Shift-Tab` | Jump to the next / previous spot in a snippet |

Same keys in the `:` command line suggestions (`Tab` works there too).

### Moving through lists

| Key           | What it does                               |
|---------------|--------------------------------------------|
| `]q` / `[q`   | Next / previous quickfix item              |
| `]Q` / `[Q`   | Last / first quickfix item                 |
| `]l` / `[l`   | Next / previous location list item         |
| `]L` / `[L`   | Last / first location list item            |
| `]b` / `[b`   | Next / previous buffer                     |
| `]B` / `[B`   | Last / first buffer                        |
| `Ctrl-o` / `Ctrl-i` | Back / forward through places you jumped to |

### Windows (splits)

You can keep Ctrl held for the second key too: `Ctrl-w Ctrl-h` works the
same as `Ctrl-w h`.

| Key                          | What it does                                            |
|------------------------------|---------------------------------------------------------|
| `Ctrl-w h` / `j` / `k` / `l` | Move to the window left / below / above / right         |
| `Ctrl-w w`                   | Move to the next window (cycles through them)           |
| `Ctrl-w p`                   | Go back to the window you were in before                |
| `Ctrl-w s`                   | Split: new window below, same file (`:split`)           |
| `Ctrl-w v`                   | Split: new window on the right, same file (`:vsplit`)   |
| `Ctrl-w c`                   | Close this window (the file stays open as a buffer)     |
| `Ctrl-w q`                   | Close this window, and quit Neovim if it's the last one |
| `Ctrl-w o`                   | Close all the other windows ("only")                    |
| `Ctrl-w =`                   | Make all windows the same size                          |
| `Ctrl-w +` / `-`             | Taller / shorter (put a number first, e.g. `5 Ctrl-w +`) |
| `Ctrl-w >` / `<`             | Wider / narrower                                        |
| `Ctrl-w H` / `J` / `K` / `L` | Move this window to the far left / bottom / top / right |
| `Ctrl-w x`                   | Swap this window with the next one                      |
| `Ctrl-w T`                   | Move this window into its own tab                       |

New splits open on the right / below (`splitright` and `splitbelow` in
`config/options.lua`). `Ctrl-w d` (show the diagnostic message) is under
Diagnostics.

### Editing

| Key                 | What it does                                         |
|---------------------|------------------------------------------------------|
| `gcc`               | Comment / uncomment this line                        |
| `gc` + motion       | Comment / uncomment, e.g. `gcip` a paragraph, `gc` in visual mode |
| `]<Space>` / `[<Space>` | Add an empty line below / above                  |
| `Y`                 | Copy to the end of the line                          |
| `&`                 | Repeat the last `:s` replace on this line            |
| `gx`                | Open the link or file path under the cursor          |
| `.`                 | Repeat the last change                               |

### Selecting code

| Key              | What it does                                          |
|------------------|-------------------------------------------------------|
| `an` / `in`      | Visual mode: grow / shrink the selection by code block (e.g. `van` `an` `an`) |
| `]n` / `[n`      | Visual mode: select the next / previous code node     |
