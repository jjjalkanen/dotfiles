-- UI: color scheme, status line, icons, syntax highlighting, which-key
return {
  -- Keybinding popup: press <Space> and wait to see all available bindings
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      require("which-key").setup({
        delay = 400,  -- ms after pressing a key before popup appears
        icons = { mappings = true },
      })
      -- Label the top-level groups so the popup is readable
      require("which-key").add({
        { "<leader>f", group = "find (telescope)" },
        { "<leader>g", group = "git" },
        { "<leader>t", group = "toggle" },
        { "<leader>r", group = "refactor / rename" },
        { "<leader>c", group = "code action" },
      })
    end,
  },

  -- Catppuccin Mocha — matches the kitty terminal theme
  {
    "catppuccin/nvim",
    name     = "catppuccin",
    priority = 1000,   -- load before everything else
    config   = function()
      require("catppuccin").setup({
        flavour = "mocha",
        integrations = {
          nvimtree  = true,
          telescope = { enabled = true },
          gitsigns  = true,
          mason     = true,
          treesitter = true,
          native_lsp = {
            enabled = true,
            underlines = { errors = { "underline" }, warnings = { "underline" } },
          },
        },
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- Status line
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "catppuccin",
          globalstatus = true,
        },
        sections = {
          lualine_c = {
            { "filename", path = 1 },  -- show relative path, not just filename
          },
        },
      })
    end,
  },

  -- File icons (used by nvim-tree, telescope, lualine)
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- Syntax highlighting & code-aware navigation
  -- Pinned to master branch: the new main branch requires nvim 0.12+ nightly
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build  = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "c", "cpp", "python", "rust",
          "typescript", "javascript", "tsx",
          "lua", "vim", "vimdoc",
          "bash", "json", "yaml", "toml", "markdown",
        },
        auto_install = true,
        highlight = { enable = true },
        indent    = { enable = true },
      })
    end,
  },
}
