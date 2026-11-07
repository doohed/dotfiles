-- Afterglow — the palette behind ghostty's `theme = Afterglow`, one of the
-- themes ghostty ships (Ghostty.app/Contents/Resources/ghostty/themes/
-- Afterglow), not a custom file under ~/.config/ghostty/themes.
--
-- bg #212121 / fg #d0d0d0: a soft neutral charcoal with muted, slightly
-- retro accents — gold #e5b567, olive #7e8e50, steel blue #6c99bb, aqua
-- #7dd6cf, brick red #ac4142, plum #9f4e85. The bright row repeats the
-- normal row, so there are only six accents to work with.
--
-- Same trick as lua/config/cobalt2.lua, lua/config/hacktober.lua and
-- friends: there is no Afterglow plugin for neovim written in lua, so the
-- palette is registered as an extra tokyonight "style". Every highlight group
-- tokyonight already knows about — treesitter, LSP semantic tokens, snacks,
-- noice, bufferline, lualine, blink, trouble, gitsigns — gets Afterglow colors
-- for free.
--
-- Nothing loads this on its own: config/ghostty.lua calls `M.load()` when
-- ghostty's config says `theme = Afterglow`.

local M = {}

-- Accents are ghostty's Afterglow palette verbatim where they're readable.
-- Two of them aren't: the brick red sits at 2.8:1 and the plum at 3.0:1 on
-- bg #212121, fine for a terminal's occasional red error line but too dim for
-- syntax you read all day. Those two are lifted along their own hue (noted
-- below). The structural greys are derived from bg/fg, since a terminal theme
-- only defines 16 colors plus bg/fg. Contrast against bg is noted where it
-- matters.
local afterglow = {
  bg = "#212121", -- editor background (transparent below, so rarely seen)
  bg_dark = "#1b1b1b", -- sidebars, statusline, popups
  bg_dark1 = "#151515", -- palette slot 0
  bg_highlight = "#2a2a2a", -- CursorLine / CursorColumn

  fg = "#d0d0d0", -- normal text, @variable (10.4:1)
  fg_dark = "#bdbdbd", -- statusline / message text
  fg_gutter = "#4a4a4a", -- line numbers, indent guides, whitespace

  -- The palette's grey #505050 is 2.0:1 — invisible as prose. This is 4.1:1
  -- and still neutral, so comments recede without disappearing.
  comment = "#808080",

  blue = "#6c99bb", -- functions' neighbours: titles, directories (5.3:1)
  blue0 = "#2b3d4b", -- search background
  blue1 = "#7dd6cf", -- types, Special (aqua, 9.5:1)
  blue2 = "#6c99bb", -- diagnostics: info
  blue5 = "#bdbdbd", -- operators, punctuation
  blue6 = "#7dd6cf", -- regexes
  blue7 = "#283038", -- diff change

  -- Afterglow's signature is red keywords against gold functions. The
  -- palette's #ac4142, lifted to 4.6:1 without changing hue, on all three of
  -- tokyonight's keyword-ish slots so `Keyword`, `@keyword` and `Statement`
  -- can't drift apart.
  cyan = "#d06a6b", -- keywords
  purple = "#d06a6b", -- @keyword
  magenta = "#d06a6b", -- statements, @keyword.function, string escapes
  magenta2 = "#c070a5",

  green = "#7e8e50", -- strings (4.5:1, verbatim)
  green1 = "#9aa86a", -- properties, struct members (lifted olive, 6.3:1)
  green2 = "#7e8e50", -- diff add
  teal = "#7dd6cf", -- diagnostics: hint

  -- Plum #9f4e85 lifted to 4.7:1 for constants, numbers and booleans.
  orange = "#c070a5",
  yellow = "#e5b567", -- diagnostics: warning (8.5:1)
  red = "#c070a5", -- `this` / `self` and friends
  red1 = "#d06a6b", -- diagnostics: error

  dark3 = "#505050", -- NonText, SpecialKey (palette slot 8)
  dark5 = "#6a6a6a", -- Conceal
  terminal_black = "#505050",

  git = { add = "#7e8e50", change = "#e5b567", delete = "#ac4142" },
}

-- The exact 16 ANSI colors from ghostty's "Afterglow" theme, so `:terminal`
-- stays identical to the outer ghostty window. tokyonight derives its own
-- (brightened) set from the palette, so `terminal_colors` is off below and
-- these are pinned by hand instead.
local ansi = {
  [0] = "#151515",
  [1] = "#ac4142",
  [2] = "#7e8e50",
  [3] = "#e5b567",
  [4] = "#6c99bb",
  [5] = "#9f4e85",
  [6] = "#7dd6cf",
  [7] = "#d0d0d0",
  [8] = "#505050",
  [9] = "#ac4142",
  [10] = "#7e8e50",
  [11] = "#e5b567",
  [12] = "#6c99bb",
  [13] = "#9f4e85",
  [14] = "#7dd6cf",
  [15] = "#f5f5f5",
}

---@param transparent boolean let ghostty's background-opacity show through
function M.load(transparent)
  -- Register the palette as a style before anything loads it. Extending the
  -- `night` palette means any slot tokyonight adds later still has a sane
  -- value instead of erroring out.
  require("tokyonight.colors").styles.afterglow = function()
    return vim.tbl_deep_extend("force", require("tokyonight.colors").styles.night, afterglow)
  end

  require("tokyonight").setup({
    style = "afterglow",
    transparent = transparent,
    terminal_colors = false,
    styles = {
      comments = { italic = true },
      keywords = { italic = false },
      sidebars = "transparent",
      floats = "transparent",
    },
    on_highlights = function(hl, c)
      local gold = "#e5b567"

      -- Functions in gold — the other half of Afterglow's red/gold pairing.
      -- tokyonight puts them on `blue`, which here is the quieter steel blue.
      hl.Function = { fg = gold }
      hl["@function"] = { fg = gold }
      hl["@function.call"] = { fg = gold }
      hl["@function.method"] = { fg = gold }
      hl["@function.method.call"] = { fg = gold }
      hl["@lsp.type.function"] = { fg = gold }
      hl["@lsp.type.method"] = { fg = gold }

      -- The cursor is ghostty's own cursor-color / cursor-text pair, so the
      -- block sitting in neovim matches the one in the shell beside it.
      hl.Cursor = { fg = "#151515", bg = "#d0d0d0" }
      hl.lCursor = { fg = "#151515", bg = "#d0d0d0" }
      hl.CursorIM = { fg = "#151515", bg = "#d0d0d0" }
      -- "Where you are" runs on the aqua: the brightest accent, and not one
      -- that syntax already uses everywhere (gold is functions).
      hl.CursorLineNr = { fg = "#7dd6cf", bold = true }
      hl.MatchParen = { fg = "#7dd6cf", bold = true }
      hl.IncSearch = { fg = "#151515", bg = gold }
      -- ghostty's own selection-background, so a visual selection in neovim
      -- and one in the shell next to it are the same colour.
      hl.Visual = { bg = "#303030" }
      hl.VisualNOS = { bg = "#303030" }
      -- Parameters are plain text, not another accent.
      hl["@variable.parameter"] = { fg = c.fg_dark }
      -- Folders, on the steel blue. Folder *icons* follow along:
      -- lua/plugins/mini-icons.lua links MiniIconsFolder to this group.
      -- Snacks' picker and explorer link SnacksPickerDirectory here too.
      hl.Directory = { fg = "#6c99bb" }
      -- Dashboard (lua/plugins/dashboard.lua). tokyonight drives
      -- SnacksDashboardDesc from `cyan` and SnacksDashboardSpecial from
      -- `purple`, which this palette points at the keyword red — so the menu
      -- would come out red without anyone choosing that. Pinned to the blues
      -- instead, with gold art on top.
      hl.SnacksDashboardHeader = { fg = gold }
      hl.SnacksDashboardDesc = { fg = "#6c99bb" }
      hl.SnacksDashboardSpecial = { fg = "#7dd6cf" }

      -- Cmdline, in steel blue. Two sets of groups, because what you actually
      -- see depends on whether noice is running:
      --   MsgArea      is vim's own ":" line and message area at the bottom
      --   NoiceCmdline is noice's replacement for that same bottom line
      --   NoiceCmdlinePopup* is the centred palette LazyVim turns ":" into
      --                (`presets.command_palette = true`)
      -- noice registers its own groups with `default = true`, so these
      -- explicit values win regardless of load order.
      local blue = "#6c99bb"
      hl.MsgArea = { fg = blue }
      hl.NoiceCmdline = { fg = blue }
      hl.NoiceCmdlinePopup = { fg = blue }
      hl.NoiceCmdlineIcon = { fg = blue }
      hl.NoiceCmdlinePopupBorder = { fg = blue }
      hl.NoiceCmdlinePopupTitle = { fg = blue }
      hl.NoiceCmdlineIconSearch = { fg = blue }
      hl.NoiceCmdlinePopupBorderSearch = { fg = blue }
    end,
  })

  vim.cmd.colorscheme("tokyonight")
  for slot, color in pairs(ansi) do
    vim.g["terminal_color_" .. slot] = color
  end
end

return M
