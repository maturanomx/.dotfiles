# Keybindings

Custom bindings defined in this repo, plus the plugin defaults worth knowing.

## Vicinae

Source: `vicinae/settings.json`.

| Key         | Action                            |
| ----------- | --------------------------------- |
| `Opt+Space` | Toggle the launcher, from any app |

## kitty

Source: `kitty/kitty.conf`.
The active tab shows the current mode, e.g. `1 zsh [pane]`.

### Tabs

| Key                           | Action                |
| ----------------------------- | --------------------- |
| `Cmd+T`                       | New tab               |
| `Cmd+Shift+W`                 | Close tab             |
| `Cmd+H` / `Cmd+L`             | Previous / next tab   |
| `Cmd+Shift+H` / `Cmd+Shift+L` | Move tab left / right |
| `Cmd+1` … `Cmd+9`             | Go to tab N           |

### Panes

| Key           | Action                      |
| ------------- | --------------------------- |
| `Cmd+D`       | Split to the right          |
| `Cmd+Shift+D` | Split below                 |
| `Cmd+Enter`   | Split along the longer side |
| `Cmd+W`       | Close pane                  |

#### Pane mode: `Cmd+Space`, then one key

The mode ends after one action. `Esc` or any other key cancels.
Needs Spotlight's `Cmd+Space` shortcut turned off (System Settings → Keyboard → Keyboard Shortcuts → Spotlight).

| Key                                           | Action                              |
| --------------------------------------------- | ----------------------------------- |
| `H` / `J` / `K` / `L`                         | Focus pane left / down / up / right |
| `Shift+H` / `Shift+J` / `Shift+K` / `Shift+L` | Move pane left / down / up / right  |
| `S`                                           | Swap with another pane (pick one)   |
| `Z`                                           | Zoom pane (toggle)                  |
| `=`                                           | Equalize pane sizes                 |
| `1` … `9`                                     | Move pane to tab N                  |
| `T`                                           | Move pane to a new tab              |

#### Resize mode: `Cmd+R`

Stays on until `Esc` or `Enter`; other keys are ignored.

| Key       | Action              |
| --------- | ------------------- |
| `H` / `L` | Narrower / wider    |
| `J` / `K` | Shorter / taller    |
| `=`       | Equalize pane sizes |

### Scrollback

| Key               | Action                                                   |
| ----------------- | -------------------------------------------------------- |
| `Cmd+↑` / `Cmd+↓` | Jump to the previous / next shell prompt                 |
| `Ctrl+Shift+H`    | Open the scrollback in nvim, in color (`q` or `Esc` out) |
| `Ctrl+Shift+G`    | Open the last command's output the same way              |

### Mouse

| Action       | Effect                     |
| ------------ | -------------------------- |
| Select text  | Copies it to the clipboard |
| Middle-click | Pastes the clipboard       |
| Hover a pane | Focuses it                 |

### Font size

Applies to the current window only.

| Key               | Action         |
| ----------------- | -------------- |
| `Cmd+=` / `Cmd++` | Bigger (+1pt)  |
| `Cmd+-`           | Smaller (−1pt) |
| `Cmd+0`           | Reset          |

## zsh

Source: `zsh/zshrc`, `zsh/plugins.txt`. The line editor is in vi mode
([zsh-vi-mode](https://github.com/jeffreytse/zsh-vi-mode)); these apply in insert mode.

| Key               | Action                                     |
| ----------------- | ------------------------------------------ |
| `Up` / `Ctrl+P`   | Search history up, by the typed text       |
| `Down` / `Ctrl+N` | Search history down, by the typed text     |
| `Right`           | Accept the inline autosuggestion           |
| `.`               | Typing `...` expands to `../..`, and so on |
| `Backspace`       | After `../..`, contracts back to `..`      |
| `Esc`             | Normal mode                                |

### fzf

Shell integration defaults:

| Key      | Action                               |
| -------- | ------------------------------------ |
| `Ctrl+T` | Insert a file path (with preview)    |
| `Opt+C`  | `cd` into a directory (with preview) |
| `Ctrl+R` | Search history                       |

Inside any fzf picker (`fzf/config`):

| Key      | Action         |
| -------- | -------------- |
| `Ctrl+/` | Toggle preview |
