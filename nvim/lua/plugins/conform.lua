return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        html = { "prettier" },
        astro = { "prettier" },
        -- Prettier doesn't support Rust; rustfmt is the standard formatter
        rust = { "rustfmt" },
      },
    },
  },
  {
    -- have Mason install prettier automatically
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "prettier" } },
  },
}
