# Keybindings

Custom bindings defined in this repo, plus the plugin defaults worth knowing.

## OmniWM

Source: `omniwm/settings.luau` (also edited by OmniWM's Settings window) and `omniwm/init.luau`, for bindings Settings
can't express. `Opt` is the **left** Option key only; the right one stays free as AltGr for accents.

### Window

| Key                             | Action                                    |
| ------------------------------- | ----------------------------------------- |
| `Opt+H` / `J` / `K` / `L`       | Focus the Window left / down / up / right |
| `Opt+Shift+H` / `J` / `K` / `L` | Move the Window in that direction         |
| `Opt+Tab`                       | Focus the previously focused Window       |
| `Opt+Enter`                     | Toggle fullscreen within the Workspace    |
| `Opt+Shift+R`                   | Raise all floating Windows                |

### Columns (scrolling layout)

| Key                           | Action                                       |
| ----------------------------- | -------------------------------------------- |
| `Ctrl+Opt+Shift+H` / `L`      | Move the column left / right                 |
| `Ctrl+Opt+Home` / `End`       | Move the column to the first / last position |
| `Opt+Home` / `End`            | Focus the first / last column                |
| `Ctrl+Opt+1` … `Ctrl+Opt+9`   | Focus column N                               |
| `Opt+.` / `Opt+,`             | Cycle the column width through its presets   |
| `Opt+=` / `Opt+-`             | Widen / narrow the column                    |
| `Opt+Shift+=` / `Opt+Shift+-` | Make the Window taller / shorter             |
| `Opt+Shift+F`                 | Toggle the column at full width              |
| `Ctrl+Opt+F`                  | Expand the column into the free width        |
| `Ctrl+Opt+R`                  | Reset the Window's height                    |
| `Opt+Shift+B`                 | Balance sizes                                |
| `Opt+T`                       | Toggle the column as tabs                    |

### Workspace

| Key                                  | Action                                               |
| ------------------------------------ | ---------------------------------------------------- |
| `Opt+1` … `Opt+0`                    | Go to Workspace N, on whichever Display shows it now |
| `Opt+Shift+1` … `Opt+Shift+0`        | Send the Window to Workspace N                       |
| `Ctrl+Opt+Tab`                       | Go back to the previous Workspace                    |
| `Ctrl+Opt+Shift+K` / `J`             | Send the Window to the Workspace above / below       |
| `Ctrl+Opt+Shift+PageUp` / `PageDown` | Send the column to the Workspace above / below       |
| `Opt+Shift+Space`                    | Toggle the layout: scrolling ↔ tree (dwindle)        |

### Display

| Key                                 | Action                                               |
| ----------------------------------- | ---------------------------------------------------- |
| `Opt+Cmd+S`                         | Swap the Workspace with the one on the other Display |
| `Opt+Cmd+H` / `J` / `K` / `L`       | Move the Workspace to the Display in that direction  |
| `Opt+Shift+Cmd+H` / `J` / `K` / `L` | Move the Window to the Display in that direction     |
| `` Ctrl+Cmd+` ``                    | Focus the previously focused Display                 |

Each Workspace has a home Display: 1–6 on the external one, 7–0 on the laptop.
Moving or swapping a Workspace is temporary: it goes home when OmniWM restarts, when settings are applied again
(including saving `settings.luau`), or when its Display is unplugged.

### Tools

| Key                             | Action                                |
| ------------------------------- | ------------------------------------- |
| `Ctrl+Opt+Space`                | Command palette                       |
| `Opt+Shift+O`                   | Overview of all Workspaces            |
| `Ctrl+Opt+M`                    | Open the focused app's menu anywhere  |
| `` Opt+` ``                     | Toggle the drop-down (Quake) terminal |
| `Opt+Cmd+Z` / `Opt+Shift+Cmd+Z` | Undo / redo a layout change           |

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
