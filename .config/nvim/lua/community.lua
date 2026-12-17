-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

-- Only load programming language support in 'development IDE' environments
local dev_ide = vim.env.PYAMSOFT_DEVELOPMENT_IDE == "1"

---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  -- Colors
  { import = "astrocommunity.colorscheme.catppuccin" },
  -- Formatting
  { import = "astrocommunity.editing-support.conform-nvim" },
  -- Languages

  -- Configuration Files
  { import = "astrocommunity.pack.bash" },
  { import = "astrocommunity.pack.docker" },
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.pack.json" },
  { import = "astrocommunity.pack.mdx" },
  { import = "astrocommunity.pack.toml" },
  { import = "astrocommunity.pack.xml" },
  { import = "astrocommunity.pack.yaml" },

  -- Programming for projects
  dev_ide and { import = "astrocommunity.pack.kotlin" } or {},
  dev_ide and { import = "astrocommunity.pack.typescript" } or {},
}
