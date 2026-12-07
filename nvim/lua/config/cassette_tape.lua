-- Cassette Tape — the palette behind ghostty's `theme = "Cassette Tape"`, one
-- of the themes ghostty ships (Ghostty.app/Contents/Resources/ghostty/themes/
-- Cassette Tape), not a custom file under ~/.config/ghostty/themes.
--
-- The only *light* theme in this set: bg #fff7ed (cream tape label) / fg
-- #2b1b12 (dark walnut), with deep, ink-like accents — brick #b91c1c, olive
-- #3f6212, crimson #be123c, rust #7c2d12, teal #0f766e, amber #b45309, brown
-- #6b4f3f. The bright row is the same hues, darker.
--
-- Same trick as lua/config/cobalt2.lua, lua/config/hacktober.lua and
-- friends: there is no Cassette Tape plugin for neovim, so the palette is
-- registered as an extra tokyonight "style". Every highlight group tokyonight
-- already knows about — treesitter, LSP semantic tokens, snacks, noice,
-- bufferline, lualine, blink, trouble, gitsigns — gets Cassette Tape colors
-- for free.
--
-- Being light changes one thing about how it loads: see `M.load()`. The
-- statusline has its own theme file too, lua/lualine/themes/
-- tokyonight-cassette_tape.lua, because lualine's guess comes out black.
--
-- Nothing loads this on its own: config/ghostty.lua calls `M.load()` when
-- ghostty's config says `theme = "Cassette Tape"`.

local M = {}

-- Every accent is ghostty's palette verbatim: on a cream background they all
-- clear 4.5:1 without any lifting (contrast against bg #fff7ed noted). The
-- structural ramp — bg_dark, bg_highlight, fg_gutter, comment — is derived,
-- since a terminal theme only defines 16 colors plus bg/fg. On a light theme
-- that ramp runs *darker* than bg rather than lighter.
local cassette = {
  bg = "#fff7ed", -- editor background (transparent below, so rarely seen)
  bg_dark = "#f6eadb", -- sidebars, statusline, popups
  bg_dark1 = "#efdfcb",
  bg_highlight = "#f8ecdc", -- CursorLine / CursorColumn

  fg = "#2b1b12", -- normal text, @variable (15.6:1)
  fg_dark = "#514339", -- statusline / message text (palette slot 0, 8.9:1)
  -- Line numbers, indent guides, whitespace. The palette's tan #c4b39a is
  -- 1.9:1 — fine for indent guides, too faint for line numbers. 2.7:1 here.
  fg_gutter = "#a8957c",

  -- Warm brown-grey, 4.7:1: recedes behind code without vanishing.
  comment = "#866b58",

  blue = "#0f766e", -- functions, titles (teal, 5.2:1)
  blue0 = "#f9d6a8", -- search background (amber tint)
  blue1 = "#b45309", -- types, Special (amber, 4.7:1)
  blue2 = "#0f766e", -- diagnostics: info
  blue5 = "#514339", -- operators, punctuation
  blue6 = "#b45309", -- regexes
  blue7 = "#d3e6df", -- diff change (teal tint)

  -- Keywords in rust — the colour of the tape itself, and the theme's
  -- signature. All three of tokyonight's keyword-ish slots, so `Keyword`,
  -- `@keyword` and `Statement` can't drift apart.
  cyan = "#7c2d12", -- keywords (8.8:1)
  purple = "#7c2d12", -- @keyword
  magenta = "#7c2d12", -- statements, @keyword.function, string escapes
  magenta2 = "#be123c",

  green = "#3f6212", -- strings (olive, 6.7:1)
  green1 = "#6b4f3f", -- properties, struct members (brown, 7.0:1)
  green2 = "#3f6212", -- diff add
  teal = "#0f766e", -- diagnostics: hint

  orange = "#be123c", -- constants, numbers, booleans (crimson, 5.9:1)
  yellow = "#b45309", -- diagnostics: warning
  red = "#b91c1c", -- `this` / `self` and friends (6.1:1)
  red1 = "#b91c1c", -- diagnostics: error

  dark3 = "#c4b39a", -- NonText, SpecialKey (palette slot 8)
  dark5 = "#a8957c", -- Conceal
  terminal_black = "#c4b39a",

  git = { add = "#3f6212", change = "#b45309", delete = "#b91c1c" },
}

-- The exact 16 ANSI colors from ghostty's "Cassette Tape" theme, so
-- `:terminal` stays identical to the outer ghostty window. tokyonight derives
-- its own (brightened) set from the palette, so `terminal_colors` is off
-- below and these are pinned by hand instead.
local ansi = {
  [0] = "#514339",
  [1] = "#b91c1c",
  [2] = "#3f6212",
  [3] = "#be123c",
  [4] = "#7c2d12",
  [5] = "#0f766e",
  [6] = "#b45309",
  [7] = "#6b4f3f",
  [8] = "#c4b39a",
  [9] = "#941616",
  [10] = "#324e0e",
  [11] = "#9c0f31",
  [12] = "#63240e",
  [13] = "#0c5e58",
  [14] = "#904207",
  [15] = "#2b1b12",
}

---@param transparent boolean let ghostty's background show through
function M.load(transparent)
  -- Register the palette as a style before anything loads it. Extending the
  -- `night` palette means any slot tokyonight adds later still has a sane
  -- value instead of erroring out (every slot it has today is set above).
  require("tokyonight.colors").styles.cassette_tape = function()
    return vim.tbl_deep_extend("force", require("tokyonight.colors").styles.night, cassette)
  end

  require("tokyonight").setup({
    style = "cassette_tape",
    transparent = transparent,
    terminal_colors = false,
    styles = {
      comments = { italic = true },
      keywords = { italic = false },
      sidebars = "transparent",
      floats = "transparent",
    },
    on_highlights = function(hl, c)
      local amber = "#b45309"
      local rust = "#7c2d12"
      local teal = "#0f766e"
      local brown = "#6b4f3f"

      -- The cursor is ghostty's own cursor-color / cursor-text pair, so the
      -- block sitting in neovim matches the one in the shell beside it.
      hl.Cursor = { fg = "#fff7ed", bg = "#2b1b12" }
      hl.lCursor = { fg = "#fff7ed", bg = "#2b1b12" }
      hl.CursorIM = { fg = "#fff7ed", bg = "#2b1b12" }
      -- "Where you are" runs on the amber.
      hl.CursorLineNr = { fg = amber, bold = true }
      hl.MatchParen = { fg = amber, bold = true }
      hl.IncSearch = { fg = "#fff7ed", bg = amber }
      -- ghostty's selection is a full invert (walnut bg, cream text), which
      -- would wipe out syntax colours inside a visual selection. A tan wash
      -- off the palette's #c4b39a instead, so the code stays readable.
      hl.Visual = { bg = "#efdcc2" }
      hl.VisualNOS = { bg = "#efdcc2" }
      -- Parameters are plain text, not another accent.
      hl["@variable.parameter"] = { fg = c.fg_dark }
      -- Folders, in amber. Folder *icons* follow along:
      -- lua/plugins/mini-icons.lua links MiniIconsFolder to this group.
      -- Snacks' picker and explorer link SnacksPickerDirectory here too.
      hl.Directory = { fg = amber }
      -- Dashboard (lua/plugins/dashboard.lua). tokyonight drives
      -- SnacksDashboardDesc from `cyan` and SnacksDashboardSpecial from
      -- `purple`, which here are both the keyword rust — so the whole menu
      -- would come out one brown. Rust art, teal menu, amber specials.
      hl.SnacksDashboardHeader = { fg = rust }
      hl.SnacksDashboardDesc = { fg = teal }
      hl.SnacksDashboardSpecial = { fg = amber }

      -- Cmdline, in the label brown. Two sets of groups, because what you
      -- actually see depends on whether noice is running:
      --   MsgArea      is vim's own ":" line and message area at the bottom
      --   NoiceCmdline is noice's replacement for that same bottom line
      --   NoiceCmdlinePopup* is the centred palette LazyVim turns ":" into
      -- noice registers its own groups with `default = true`, so these
      -- explicit values win regardless of load order.
      hl.MsgArea = { fg = brown }
      hl.NoiceCmdline = { fg = brown }
      hl.NoiceCmdlinePopup = { fg = brown }
      hl.NoiceCmdlineIcon = { fg = brown }
      hl.NoiceCmdlinePopupBorder = { fg = brown }
      hl.NoiceCmdlinePopupTitle = { fg = brown }
      hl.NoiceCmdlineIconSearch = { fg = brown }
      hl.NoiceCmdlinePopupBorderSearch = { fg = brown }
    end,
  })

  -- Not `:colorscheme tokyonight` like the dark palettes: that entry point
  -- (tokyonight's colors/tokyonight.lua) swaps in its own `day` style whenever
  -- 'background' is light, and tokyonight.load() flips 'background' back to
  -- dark for any style that isn't `day`. Either way this palette would lose.
  -- config/ghostty.lua has already set 'background' to light before calling
  -- here, so build the highlights directly and leave 'background' alone —
  -- plugins that pick colours off it (noice, lualine's auto theme, ...) then
  -- see the truth.
  require("tokyonight.theme").setup()
  for slot, color in pairs(ansi) do
    vim.g["terminal_color_" .. slot] = color
  end
  -- Going round `:colorscheme` means the ColorScheme event never fires, so
  -- emit it by hand — lua/plugins/mini-icons.lua relinks MiniIconsFolder on
  -- it, and lualine/bufferline rebuild their colours from it.
  vim.api.nvim_exec_autocmds("ColorScheme", { pattern = vim.g.colors_name })
end

return M
