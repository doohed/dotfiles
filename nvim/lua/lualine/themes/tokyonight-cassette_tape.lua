-- lualine theme for lua/config/cassette_tape.lua.
--
-- LazyVim runs lualine with `theme = "auto"`, which first looks for a theme
-- file named after `g:colors_name` — this one, `tokyonight-cassette_tape` —
-- and only otherwise guesses colours from highlight groups. That guess reads
-- the background off `Normal` / `StatusLine`, which are transparent here, so
-- it fell back to #000000 and painted a black bar across a cream editor.
--
-- Everything stays light instead: each mode is a pale tint of its own accent
-- with the accent itself as the text, and the middle of the bar is the
-- theme's bg_dark. Nothing else needs to load this; lualine picks it up by
-- name, and reloads it on every ColorScheme event.

local fg_dark = "#514339"
local bar = "#f6eadb" -- section c: bg_dark from the palette
local inner = "#efe2d1" -- section b: a step darker than the bar

---@param accent string the mode's colour (text)
---@param tint string the same colour washed into cream (background)
local function mode(accent, tint)
  return {
    a = { bg = tint, fg = accent, gui = "bold" },
    b = { bg = inner, fg = accent },
    c = { bg = bar, fg = fg_dark },
  }
end

return {
  normal = mode("#0f766e", "#d9e2d9"), -- teal
  insert = mode("#3f6212", "#e0dfca"), -- olive
  visual = mode("#b45309", "#f3ddc9"), -- amber
  replace = mode("#b91c1c", "#f4d4cc"), -- brick
  command = mode("#7c2d12", "#ead7ca"), -- rust
  terminal = mode("#6b4f3f", "#e7dcd1"), -- brown
  inactive = {
    a = { bg = bar, fg = "#866b58" },
    b = { bg = bar, fg = "#866b58" },
    c = { bg = bar, fg = "#866b58" },
  },
}
