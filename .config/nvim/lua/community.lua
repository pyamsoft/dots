-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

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
  { import = "astrocommunity.pack.typescript" },
  { import = "astrocommunity.pack.kotlin" },
}
