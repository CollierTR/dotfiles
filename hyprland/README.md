# Hyprland (Lua)

This module is the Hyprland config under `~/.config/hypr/`. The live config is
**Lua** (`hyprland.lua` + `modules/`). The old hyprlang `.conf` files under
`config/` are kept only for rollback.

Hyprland loads `hyprland.lua` **instead of** `hyprland.conf` when the Lua file
exists. That choice is made once at startup, so switching formats always needs a
full Hyprland restart (logout / new session), not only `hyprctl reload`.

Requires Hyprland **0.55+** with Lua config support.

## Apply on the Hyprland machine

Dotfiles here are not managed by stow/chezmoi — symlink or copy manually.

1. Confirm Lua support:

   ```bash
   hyprctl version
   ```

2. Point `~/.config/hypr` at this tree (adjust if you already symlink the whole
   `hyprland/.config/hypr` directory):

   ```bash
   # Example: symlink the repo module into place
   ln -sfn ~/.dotfiles/hyprland/.config/hypr ~/.config/hypr
   ```

   Or copy:

   ```bash
   cp -a ~/.dotfiles/hyprland/.config/hypr/. ~/.config/hypr/
   ```

3. Confirm the entrypoint is present:

   ```bash
   ls -l ~/.config/hypr/hyprland.lua ~/.config/hypr/modules/
   ```

4. **Restart Hyprland** (logout and log back into the Hyprland session, or
   otherwise start a new compositor instance). Do not rely on `hyprctl reload`
   alone for the first conf → Lua cutover.

5. Verify:

   ```bash
   hyprctl monitors
   hyprctl binds
   hyprctl clients
   ```

   Watch for on-screen config errors after login. Fix modules, then
   `hyprctl reload` is fine for later Lua edits.

## Rollback to hyprlang

1. Move the Lua entrypoint aside (keep modules for later):

   ```bash
   mv ~/.config/hypr/hyprland.lua ~/.config/hypr/hyprland.lua.off
   ```

2. Restart Hyprland. With no `hyprland.lua`, the compositor loads
   `hyprland.conf` and the `config/*.conf` sources again.

3. To re-enable Lua later, restore `hyprland.lua` and restart again.

## Layout map

| Lua | Legacy |
| --- | --- |
| `hyprland.lua` | `hyprland.conf` |
| `modules/animations.lua` | `config/animations.conf` |
| `modules/autostart.lua` | `config/autostart.conf` |
| `modules/colors.lua` | `config/colors.conf` |
| `modules/decorations.lua` | `config/decorations.conf` |
| `modules/defaults.lua` | `config/defaults.conf` |
| `modules/environment.lua` | `config/environment.conf` |
| `modules/input.lua` | `config/input.conf` |
| `modules/keybinds.lua` | `config/keybinds.conf` |
| `modules/monitors.lua` | `config/monitor.conf` |
| `modules/variables.lua` | `config/variables.conf` (+ binds block) |
| `modules/windowrules.lua` | `config/windowrules.conf` |
| `modules/hypremoji.lua` | `source = ~/.config/hypremoji/hypremoji.conf` |
| *(not loaded)* | `config/workspacerules.conf` (was commented out) |

`scripts/lidclosed` is unchanged. Lid-switch binds stay commented, same as the
legacy monitor config.

## HyprEmoji

Lua cannot `source` hyprlang. `modules/hypremoji.lua` uses the upstream Lua
hook:

```lua
package.path = package.path .. ";" .. os.getenv("HOME") .. "/.config/hypremoji/?.lua"
require("hypremoji")
```

If HyprEmoji is installed but the bind is missing, run
`hypremoji setup-hyprland` once, or ensure `~/.config/hypremoji/hypremoji.lua`
exists. If HyprEmoji is not installed, the module logs and continues so the
session still starts.

## Notes from the port

- Undefined `$ALT` in the old hyprshot/hyprpicker binds was fixed to `ALT`.
- Gap toggles (`SUPER+G` / `SUPER+SHIFT+G`) call `hl.config({ general = … })`
  instead of `hyprctl keyword`.
- `render.direct_scanout` is `1` (Lua uses int `0`/`1`/`2`, not bool).
- `config/workspacerules.conf` is still unused; enable with
  `require("modules.workspacerules")` only after you add that module.
