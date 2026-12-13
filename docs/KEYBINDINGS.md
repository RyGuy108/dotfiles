# Keybindings

Every shortcut this setup adds, sorted by the program that handles it. The
tables come from [`wezterm.lua`](../wezterm.lua), [`tmux.conf`](../tmux.conf),
[`nvim/`](../nvim), [`vimrc`](../vimrc) and [`zshrc`](../zshrc). Where a key
comes from a program's defaults or from LazyVim rather than from these files,
the **Source** column says so.

Keys are written for macOS. `Cmd` is Command, `Option` is Option (Alt), and
`Ctrl+A` then `|` means press `Ctrl+A`, let go, then press `|`. In Neovim,
`Space f f` means press those keys one after another in Normal mode.

## Leaders and prefixes

| Program | Key | Notes |
| --- | --- | --- |
| WezTerm | `Cmd` | Every custom WezTerm shortcut uses `Cmd`, so none of them reach tmux or Neovim. |
| tmux | `Ctrl+A` | Replaces the default `Ctrl+B`. Press `Ctrl+A` twice to send a literal `Ctrl+A` to the program inside. |
| Neovim | `Space` (leader), `\` (local leader) | Set by LazyVim. Press `Space` and wait for the which-key popup to see what comes next. |
| Vim | none | The [`vimrc`](../vimrc) maps `Space h` and `Space e` directly. |
| Herdr | `Ctrl+B` | Herdr's own prefix. It only matters when you run `herdr`, not in tmux. |

## Which layer catches a key

The programs nest like this, and a key goes to the outermost program that has
a binding for it:

```text
WezTerm (window and its panes)
└── tmux (sessions, windows, panes)          optional
    └── zsh, Neovim, Claude Code, ...        whatever has focus
```

1. **`Cmd` keys:** WezTerm takes them. Nothing inside ever sees them.
2. **`Ctrl+A`:** tmux takes it as its prefix and waits for the next key. Outside
   tmux, `Ctrl+A` goes straight to the program (start of line in zsh,
   increment a number in Neovim).
3. **Everything else:** passes through to the focused program. In Neovim,
   `Space` starts a leader sequence only in Normal mode.

Because each layer has its own panes, each layer also has its own way to
split, move and zoom. Pick the layer you want to change:

| Job | WezTerm | tmux | Neovim |
| --- | --- | --- | --- |
| Split side by side | `Cmd+D` | `Ctrl+A` then `\|` | `Space \|` |
| Split top and bottom | `Cmd+Shift+D` | `Ctrl+A` then `-` | `Space -` |
| Move between panes | `Cmd+Option+Arrow` | `Ctrl+A` then `h` `j` `k` `l` | `Ctrl+H` `J` `K` `L` |
| Resize a pane | `Ctrl+Shift+Option+Arrow` (default) | `Ctrl+A` then `H` `J` `K` `L` (repeatable) | `Ctrl+Arrow` |
| Zoom a pane | `Cmd+Shift+Z` | `Ctrl+A` then `z` (default) | `Space w m` |
| Close a pane | `Cmd+W` | `Ctrl+A` then `x` (default) | `Space w d` |
| Reload the config | automatic on save | `Ctrl+A` then `r` | restart Neovim |

### Gotchas

- **`Ctrl+A` inside tmux:** tmux takes it, so Neovim's increment (`Ctrl+A`)
  and zsh's start of line (`Ctrl+A`) need `Ctrl+A` `Ctrl+A` while you're in
  tmux. Neovim's decrement, `Ctrl+X`, works as usual.
- **Pane movement doesn't cross layers:** `Ctrl+H/J/K/L` moves between Neovim
  windows only, and `Cmd+Option+Arrow` moves between WezTerm panes only. To
  reach a tmux pane from Neovim, use `Ctrl+A` then `h/j/k/l`.
- **`Cmd+W` closes a WezTerm pane, not a tab:** this config overrides the
  default. Closing a pane that runs tmux only detaches; the tmux session keeps
  running, and `tmux attach` brings it back.
- **No visible tabs in WezTerm:** `enable_tab_bar = false`, but the default
  `Cmd+T` still opens tabs. Use `Cmd+1` to `Cmd+9` or
  `Cmd+Shift+[` / `Cmd+Shift+]` to switch between tabs you can't see.
- **`Space h` means different things:** in Vim it clears search highlighting;
  in Neovim it opens the Harpoon menu. `Space e` opens a file explorer in both.
- **`Option` as Alt:** Neovim's `Option+J` / `Option+K` and fzf's `Option+C`
  need Option to act as Alt. WezTerm's defaults send the **left** Option key
  as Alt and use the right one to type accented characters.

## WezTerm

From [`wezterm.lua`](../wezterm.lua):

| Key | Action |
| --- | --- |
| `Cmd+D` | Split the pane side by side (new pane on the right) |
| `Cmd+Shift+D` | Split the pane top and bottom (new pane below) |
| `Cmd+W` | Close the current pane |
| `Cmd+Option+Left/Right/Up/Down` | Move to the pane in that direction |
| `Cmd+Shift+Z` | Zoom the current pane in or out |

The config keeps WezTerm's default keys, so these also work:

| Key | Action | Source |
| --- | --- | --- |
| `Cmd+C` / `Cmd+V` | Copy / paste | WezTerm default |
| `Cmd+N` | New window | WezTerm default |
| `Cmd+T`, `Cmd+1` to `Cmd+9` | New tab, go to tab (the tab bar is hidden) | WezTerm default |
| `Cmd+=` / `Cmd+-` / `Cmd+0` | Bigger / smaller / reset font size | WezTerm default |
| `Cmd+F` | Search the scrollback | WezTerm default |
| `Cmd+K` | Clear the scrollback | WezTerm default |
| `Cmd+R` | Reload the config (it also reloads on save) | WezTerm default |
| `Ctrl+Shift+X` | Copy mode (select text with the keyboard) | WezTerm default |
| `Ctrl+Shift+Space` | Quick select (pick a URL, hash or path on screen) | WezTerm default |
| `Ctrl+Shift+P` | Command palette | WezTerm default |
| `Ctrl+Shift+Option+Arrow` | Resize the pane | WezTerm default |

`wezterm show-keys` prints the full, current list.

## tmux

From [`tmux.conf`](../tmux.conf). The prefix is `Ctrl+A`, and the mouse is on,
so you can also click panes, drag borders and scroll.

| Key | Action |
| --- | --- |
| `Ctrl+A` then `Ctrl+A` | Send a literal `Ctrl+A` to the program inside |
| `Ctrl+A` then `\|` | Split side by side, in the current directory |
| `Ctrl+A` then `-` | Split top and bottom, in the current directory |
| `Ctrl+A` then `h` / `j` / `k` / `l` | Move to the pane left / down / up / right |
| `Ctrl+A` then `H` / `J` / `K` / `L` | Resize by 5 cells; keep pressing to repeat |
| `Ctrl+A` then `r` | Reload `~/.tmux.conf` |

Windows are numbered from 1 and renumber when one closes. These tmux defaults
are unchanged:

| Key | Action | Source |
| --- | --- | --- |
| `Ctrl+A` then `c` | New window | tmux default |
| `Ctrl+A` then `1` to `9` | Go to window | tmux default |
| `Ctrl+A` then `n` / `p` | Next / previous window | tmux default |
| `Ctrl+A` then `,` | Rename the window | tmux default |
| `Ctrl+A` then `w` | Pick a session or window from a tree | tmux default |
| `Ctrl+A` then `d` | Detach (the session keeps running) | tmux default |
| `Ctrl+A` then `z` | Zoom the pane in or out | tmux default |
| `Ctrl+A` then `x` | Close the pane (asks first) | tmux default |
| `Ctrl+A` then `[` | Copy mode, to scroll and select | tmux default |
| `Ctrl+A` then `?` | List every binding | tmux default |

`tmux.conf` doesn't set `mode-keys`, so copy mode uses vi keys if `$EDITOR` or
`$VISUAL` contains `vi` when the tmux server starts, and emacs keys otherwise.

## Neovim

Neovim runs [LazyVim](https://www.lazyvim.org) with the extras listed in
[`nvim/lazyvim.json`](../nvim/lazyvim.json). Most keys below come from LazyVim
or those extras, checked against the LazyVim commit pinned in
[`nvim/lazy-lock.json`](../nvim/lazy-lock.json). `Space s k` searches every
active mapping, and `Space ?` shows the ones for the current buffer.

### Added by this config

| Key | Mode | Action | Source |
| --- | --- | --- | --- |
| `F6` | Normal | Save, then run the file in a terminal split (Python, JS, TS, Java, C, C++, shell, Rust, Go) | [`keymaps.lua`](../nvim/lua/config/keymaps.lua) |
| `Ctrl+Y` | Insert | Accept the completion item | [`blink.lua`](../nvim/lua/plugins/blink.lua) |
| `Enter` | Insert | Always a new line; it never accepts a completion | [`blink.lua`](../nvim/lua/plugins/blink.lua) |

The rest of the completion keys follow blink.cmp's `default` preset:

| Key | Mode | Action | Source |
| --- | --- | --- | --- |
| `Ctrl+N` / `Ctrl+P` or `Down` / `Up` | Insert | Next / previous item | blink.cmp default |
| `Ctrl+Space` | Insert | Open the menu, or toggle the docs | blink.cmp default |
| `Ctrl+E` | Insert | Close the menu | blink.cmp default |
| `Ctrl+B` / `Ctrl+F` | Insert | Scroll the docs | blink.cmp default |
| `Tab` / `Shift+Tab` | Insert | Jump to the next / previous snippet field | blink.cmp default, LazyVim |
| `Ctrl+K` | Insert | Show or hide the signature | blink.cmp default |

### AI: Claude Code and Copilot

| Key | Mode | Action | Source |
| --- | --- | --- | --- |
| `Space a c` | Normal | Open or close Claude Code | `ai.claudecode` extra |
| `Space a f` | Normal | Focus the Claude Code pane | `ai.claudecode` extra |
| `Space a r` | Normal | Resume an earlier Claude conversation | `ai.claudecode` extra |
| `Space a C` | Normal | Continue the last Claude conversation | `ai.claudecode` extra |
| `Space a b` | Normal | Add the current file to Claude's context | `ai.claudecode` extra |
| `Space a s` | Visual | Send the selection to Claude | `ai.claudecode` extra |
| `Space a s` | Normal, in Neo-tree | Add the file under the cursor | `ai.claudecode` extra |
| `Space a a` | Normal | Accept Claude's proposed diff | `ai.claudecode` extra |
| `Space a d` | Normal | Reject Claude's proposed diff | `ai.claudecode` extra |

Copilot suggestions show up as items in the completion menu, so you accept
them with `Ctrl+Y` like any other item.

### Find files and text

| Key | Action | Source |
| --- | --- | --- |
| `Space Space` or `Space f f` | Find files (project root) | `editor.telescope` extra |
| `Space f F` | Find files (current directory) | `editor.telescope` extra |
| `Space /` or `Space s g` | Grep the project | `editor.telescope` extra |
| `Space s G` | Grep the current directory | `editor.telescope` extra |
| `Space s w` | Grep for the word under the cursor (or the selection) | `editor.telescope` extra |
| `Space ,` | Switch buffer | `editor.telescope` extra |
| `Space f r` | Recent files | `editor.telescope` extra |
| `Space f c` | Find a Neovim config file | `editor.telescope` extra |
| `Space f p` | Projects | `util.project` extra |
| `Space s b` | Search lines in this buffer | `editor.telescope` extra |
| `Space s k` | Search keymaps | `editor.telescope` extra |
| `Space s h` | Search help | `editor.telescope` extra |
| `Space s R` | Resume the last search | `editor.telescope` extra |
| `Space s r` | Search and replace across files | LazyVim (grug-far) |
| `Space e` / `Space E` | File tree (project root / current directory) | `editor.neo-tree` extra |
| `Space H` | Add the file to Harpoon | `editor.harpoon2` extra |
| `Space h` | Harpoon menu | `editor.harpoon2` extra |
| `Space 1` to `Space 9` | Jump to Harpoon file 1 to 9 | `editor.harpoon2` extra |

### Buffers, windows and tabs

| Key | Action | Source |
| --- | --- | --- |
| `Shift+H` / `Shift+L` | Previous / next buffer | LazyVim |
| `Space b b` | Switch to the last buffer | LazyVim |
| `Space b d` | Close the buffer | LazyVim |
| `Space b o` | Close every other buffer | LazyVim |
| `Space b p` | Pin the buffer | LazyVim |
| `Space -` / `Space \|` | Split below / right | LazyVim |
| `Ctrl+H` / `J` / `K` / `L` | Move to the window left / below / above / right | LazyVim |
| `Ctrl+Arrow` | Resize the window | LazyVim |
| `Space w d` | Close the window | LazyVim |
| `Space w m` | Zoom the window in or out | LazyVim |
| `Space Tab Tab` | New tab | LazyVim |
| `Space Tab ]` / `Space Tab [` | Next / previous tab | LazyVim |
| `Space Tab d` | Close the tab | LazyVim |
| `Ctrl+/` | Floating terminal | LazyVim |
| `Space f t` | Terminal (project root) | LazyVim |

### Code and LSP

| Key | Action | Source |
| --- | --- | --- |
| `g d` | Go to definition | LazyVim |
| `g r` | References | LazyVim |
| `g I` / `g y` / `g D` | Implementation / type definition / declaration | LazyVim |
| `K` | Hover docs | LazyVim |
| `Space c a` | Code action | LazyVim |
| `Space c r` | Rename the symbol, with a live preview | `editor.inc-rename` extra |
| `Space c R` | Rename the file | LazyVim |
| `Space c f` | Format | LazyVim |
| `Space c o` | Organize imports, where the language server supports it | LazyVim |
| `Space c s` | Symbol outline | `editor.outline` extra |
| `Space c d` | Diagnostics for this line | LazyVim |
| `]d` / `[d` | Next / previous diagnostic | LazyVim |
| `]e` / `[e` | Next / previous error | LazyVim |
| `]]` / `[[` | Next / previous use of the word under the cursor | LazyVim |
| `Space x x` | Diagnostics list | LazyVim (Trouble) |
| `Space x t` | TODO comments list | LazyVim (Trouble) |
| `]t` / `[t` | Next / previous TODO comment | LazyVim |

Some languages add their own keys:

| Key | Action | Source |
| --- | --- | --- |
| `Space c p` | Markdown preview | `lang.markdown` extra |
| `Space c v` | Pick a Python virtualenv | `lang.python` extra |
| `Space c h` | Switch between C/C++ source and header | `lang.clangd` extra |
| `g D` / `g R` | TypeScript: source definition / file references | `lang.typescript.vtsls` extra |
| `Space c M` / `Space c D` | TypeScript: add missing imports / fix all | `lang.typescript.vtsls` extra |
| `Space D` | Database UI | `lang.sql` extra |

### Refactor, test and run tasks

| Key | Mode | Action | Source |
| --- | --- | --- | --- |
| `Space r s` | Normal, Visual | Pick a refactor | `editor.refactoring` extra |
| `Space r f` | Normal, Visual | Extract a function | `editor.refactoring` extra |
| `Space r i` | Normal, Visual | Inline a variable | `editor.refactoring` extra |
| `Space r p` / `Space r c` | Normal | Add / remove debug prints | `editor.refactoring` extra |
| `Space t r` | Normal | Run the nearest test | `test.core` extra |
| `Space t t` | Normal | Run the tests in this file | `test.core` extra |
| `Space t T` | Normal | Run every test file | `test.core` extra |
| `Space t l` | Normal | Run the last test again | `test.core` extra |
| `Space t s` / `Space t o` | Normal | Test summary / test output | `test.core` extra |
| `Space o o` | Normal | Run a task | `editor.overseer` extra |
| `Space o w` | Normal | Task list | `editor.overseer` extra |

### Git

| Key | Action | Source |
| --- | --- | --- |
| `Space g g` | Lazygit (project root) | LazyVim |
| `Space g s` | Git status | `editor.telescope` extra |
| `Space g c` | Commits | `editor.telescope` extra |
| `Space g b` | Blame this line | LazyVim |
| `Space g f` | History of this file | LazyVim |
| `Space g B` | Open the file on GitHub | LazyVim |
| `Space g e` | Git file tree | `editor.neo-tree` extra |
| `]h` / `[h` | Next / previous changed hunk | LazyVim |
| `Space g h s` / `Space g h r` | Stage / reset the hunk | LazyVim |
| `Space g h p` | Preview the hunk | LazyVim |

### Editing and moving around

| Key | Mode | Action | Source |
| --- | --- | --- | --- |
| `s` | Normal, Visual | Jump anywhere on screen by typing a label | LazyVim (flash) |
| `S` | Normal, Visual | Select a syntax node by label | LazyVim (flash) |
| `Ctrl+Space` | Normal, Visual | Grow the selection by syntax node | LazyVim (flash) |
| `Ctrl+S` | Normal, Insert, Visual | Save | LazyVim |
| `Option+J` / `Option+K` | Normal, Insert, Visual | Move the line or selection down / up | LazyVim |
| `g c c` | Normal | Comment the line | Neovim default |
| `g c o` / `g c O` | Normal | Add a comment below / above | LazyVim |
| `Ctrl+A` / `Ctrl+X` | Normal, Visual | Increment / decrement numbers, dates and booleans | `editor.dial` extra |
| `Space p` | Normal | Yank history | `coding.yanky` extra |
| `[y` / `]y` | Normal | After a paste, cycle through earlier yanks | `coding.yanky` extra |
| `Space u w` | Normal | Toggle line wrap | LazyVim |
| `Space u t` | Normal | Toggle the sticky function header | `ui.treesitter-context` extra |
| `Space q s` | Normal | Restore the last session for this directory | LazyVim |
| `Space q q` | Normal | Quit everything | LazyVim |

## Vim

Plain Vim, from [`vimrc`](../vimrc):

| Key | Action |
| --- | --- |
| `Space h` | Clear search highlighting |
| `Space e` | Open the built-in file browser (`:Explore`) |

## Zsh

[`zshrc`](../zshrc) loads fzf's key bindings and zsh-autosuggestions, which
bring these keys:

| Key | Action | Source |
| --- | --- | --- |
| `Ctrl+R` | Search command history | fzf default |
| `Ctrl+T` | Insert a file path picked from a list | fzf default |
| `Option+C` | `cd` into a directory picked from a list | fzf default |
| `Right arrow` or `End` | Accept the grey suggestion | zsh-autosuggestions default |

## Herdr and Claude Code

Herdr's prefix is `Ctrl+B`. `Ctrl+B` then `Q` detaches without stopping the
panes, and running `herdr` again reattaches (see
[`ENGINEERING_WORKFLOWS.md`](ENGINEERING_WORKFLOWS.md)). Run `herdr --help`
for the rest.

This repo doesn't change Claude Code's own keys. The Neovim side of Claude
Code is under [AI: Claude Code and Copilot](#ai-claude-code-and-copilot).

## Keeping this up to date

When you change a binding, update the matching table here in the same commit.
To check what's actually active:

```bash
wezterm show-keys                 # every WezTerm binding, defaults included
tmux list-keys -T prefix          # every Ctrl+A binding (inside tmux)
nvim +'Telescope keymaps'         # every Neovim mapping, searchable
```

After updating LazyVim (`:Lazy update`), compare its
[keymaps page](https://www.lazyvim.org/keymaps) with the Neovim tables above.
