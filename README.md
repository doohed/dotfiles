# doohed / dotfiles

My macOS setup: **Ghostty** + **fish** + **Neovim** (LazyVim) + **fastfetch**.

The idea is one source of truth for colour. Set a theme in Ghostty and
Neovim follows it: it reads the `theme =` line out of `ghostty/config`,
loads the matching palette and repaints every open editor the moment the
file is saved.

```
theme = "Cassette Tape"        # ghostty/config: change this line…
```
…and every running `nvim` switches with it. `:GhosttyTheme` re-syncs by hand.

## Themes

Every card below is the real thing: the code is coloured with the highlight
groups Neovim actually ends up with, and the swatches are Ghostty's 16
terminal colours for that theme.

<table>
  <tr>
    <td><img src="assets/themes/cassette-tape.svg" alt="Cassette Tape" width="420"></td>
    <td><img src="assets/themes/hacktober-lumen.svg" alt="Hacktober Lumen" width="420"></td>
  </tr>
  <tr>
    <td><img src="assets/themes/afterglow.svg" alt="Afterglow" width="420"></td>
    <td><img src="assets/themes/cobalt2.svg" alt="Cobalt2" width="420"></td>
  </tr>
  <tr>
    <td><img src="assets/themes/atlas-ragnarok.svg" alt="Atlas Ragnarok" width="420"></td>
    <td><img src="assets/themes/noctis-obscuro.svg" alt="Noctis Obscuro" width="420"></td>
  </tr>
  <tr>
    <td><img src="assets/themes/black-metal-bathory.svg" alt="Black Metal (Bathory)" width="420"></td>
    <td></td>
  </tr>
</table>

| Ghostty `theme =` | Neovim gets | Notes |
| --- | --- | --- |
| `"Cassette Tape"` | [`cassette_tape.lua`](nvim/lua/config/cassette_tape.lua) | The light one. Cream tape label, walnut text, rust keywords. Has its own lualine theme too. |
| `"Hacktober Lumen"` | [`hacktober.lua`](nvim/lua/config/hacktober.lua) | Custom Ghostty theme ([`ghostty/themes`](ghostty/themes/Hacktober%20Lumen)): Hacktober with a properly bright accent row. |
| `Hacktober` | [`hacktober.lua`](nvim/lua/config/hacktober.lua) | Autumn: rust, amber, moss. |
| `Afterglow` | [`afterglow.lua`](nvim/lua/config/afterglow.lua) | Neutral charcoal, red keywords, gold functions. |
| `Cobalt2` | [`cobalt2.lua`](nvim/lua/config/cobalt2.lua) | Deep blue with yellow/orange. |
| `"Atlas Ragnarok"` | [`atlas_ragnarok.lua`](nvim/lua/config/atlas_ragnarok.lua) | Pure black, blues, mint and coral. |
| `"Noctis Obscuro"` | [`noctis_obscuro.lua`](nvim/lua/config/noctis_obscuro.lua) | Near-black teal. |
| `"Black Metal (…)"` | [black-metal-theme-neovim](https://github.com/metalelf0/black-metal-theme-neovim) | Every Black Metal variant Ghostty ships maps to the plugin's matching palette. |

None of these have a Neovim plugin, so each palette is registered as an extra
[tokyonight](https://github.com/folke/tokyonight.nvim) style. Treesitter, LSP,
snacks, noice, lualine, gitsigns and friends all get the colours for free.
`:terminal` is pinned to Ghostty's exact 16 colours, so it matches the
window around it. Accents that are too dim to read as syntax are lifted along
their own hue, with the contrast ratios noted in the file.

## What's in here

### `ghostty/`
- JetBrainsMono Nerd Font, 13pt, 20px padding, blinking block cursor
- Starts fish directly (`command = fish --login --interactive`) without `chsh`
- Left Option works as Alt
- `themes/Hacktober Lumen`: custom palette

### `nvim/`
LazyVim, plus:
- [`config/ghostty.lua`](nvim/lua/config/ghostty.lua): the Ghostty → Neovim theme sync (file watcher + `:GhosttyTheme`), and it handles switching between light and dark themes
- [`plugins/dashboard.lua`](nvim/lua/plugins/dashboard.lua): custom braille art on the snacks dashboard
- [`plugins/mini-icons.lua`](nvim/lua/plugins/mini-icons.lua): folder icons follow each theme's `Directory` colour
- [`plugins/conform.lua`](nvim/lua/plugins/conform.lua): prettier for JS/TS/HTML/Astro, rustfmt for Rust
- [`plugins/ollama.lua`](nvim/lua/plugins/ollama.lua): local LLM prompt on `<leader>ai` (llama3)

### `fish/`
- [tide](https://github.com/IlanCosman/tide) prompt via [fisher](https://github.com/jorgebucaran/fisher)
- `tide_hacktober` / `tide_hacktober_lumen`: paint the prompt in the Hacktober palettes (re-run after `tide configure`)
- `Ctrl+F`: fzf jump to any project / `~/.config`
- zoxide, eza (`ll`), bat previews in fzf, `vim` → `nvim`
- Homebrew, Go, Node, cargo and Docker on `PATH`

### `fastfetch/`
Custom braille logo and boxed hardware/software sections, coloured in the
Atlas Ragnarok palette.

## Install

```sh
git clone https://github.com/doohed/dotfiles ~/code/dotfiles
cd ~/code/dotfiles
for d in ghostty nvim fish fastfetch; do
  ln -sfn "$PWD/$d" ~/.config/$d   # back up anything already there first
done
```

Needs: [Ghostty](https://ghostty.org), Neovim 0.10+, fish, fastfetch, a Nerd
Font, plus `fzf`, `zoxide`, `eza` and `bat` for the shell extras. Inside fish,
`fisher update` installs tide. Neovim installs its plugins on first launch.
