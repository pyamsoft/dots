-- The Kotlin pack stays imported so future additions get picked up automatically.
--
-- We replace parts of the pack:
--   kotlin-language-server -> kotlin-lsp (official JetBrains server)
--   ktlint                 -> ktfmt

-- Only load programming language support in 'development IDE' environments
local dev_ide = vim.env.PYAMSOFT_DEVELOPMENT_IDE == "1"
if not dev_ide then return {} end

local drop = { ["kotlin-language-server"] = true, ktlint = true }

return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(t) return not drop[t] end, opts.ensure_installed or {})
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "kotlin-lsp", "ktfmt" })
    end,
  },
  {
    "nvimtools/none-ls.nvim",
    optional = true,
    opts = function(_, opts)
      opts.sources = vim.tbl_filter(function(s) return s.name ~= "ktlint" end, opts.sources or {})
    end,
  },
  {
    "AstroNvim/astrolsp",
    opts = {
      servers = { "kotlin_lsp" },
      handlers = { kotlin_language_server = false },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = { formatters_by_ft = { kotlin = { "ktfmt" } } },
  },

  -- Plus for reading Java source code
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "java" })
    end,
  },
}
