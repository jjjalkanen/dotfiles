-- LSP, completion, and diagnostics
-- Uses nvim 0.11+ native vim.lsp.config / vim.lsp.enable API.
-- Mason installs language servers on first launch (requires internet).
-- Run :Mason to see status or install additional servers.
--
-- Installed servers:
--   pyright        Python
--   ts_ls          TypeScript / JavaScript
--   rust_analyzer  Rust
--   clangd         C / C++
--
-- Key bindings (attached when LSP connects to a buffer):
--   gd   go to definition        gD   go to declaration
--   gr   find all references     gi   go to implementation
--   gy   go to type definition   K    hover docs
--   <leader>rn  rename symbol    <leader>ca  code action
--   [d / ]d     prev/next diagnostic
--   <leader>k   show diagnostic float
--   Ctrl+click  go to definition  (Ctrl+O to jump back — built-in)

return {
  -- ── Mason: LSP server installer ─────────────────────────────
  {
    "williamboman/mason.nvim",
    build  = ":MasonUpdate",
    config = function()
      require("mason").setup({ ui = { border = "rounded" } })
    end,
  },

  -- ── Bridge: mason ↔ nvim 0.11 native LSP ───────────────────
  -- mason-lspconfig now calls vim.lsp.enable() for installed servers
  -- automatically (automatic_enable = true is the default).
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "pyright", "ts_ls", "rust_analyzer", "clangd" },
      })
    end,
  },

  -- ── nvim-lspconfig: provides default server definitions ─────
  -- (cmd, filetypes, root_dir) — we no longer call .setup() on it,
  -- we use vim.lsp.config() overrides + mason-lspconfig automatic_enable.
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Apply capabilities to all servers (wildcard supported in 0.11+)
      vim.lsp.config("*", { capabilities = capabilities })

      -- Per-server overrides
      vim.lsp.config("rust_analyzer", {
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = { command = "clippy" },
            cargo       = { allFeatures = true },
          },
        },
      })

      -- Keymaps attached when any LSP server connects to a buffer
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
        callback = function(ev)
          local tele = require("telescope.builtin")
          local function map(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = ev.buf, desc = desc })
          end

          map("gd",         tele.lsp_definitions,      "Go to definition")
          map("gD",         vim.lsp.buf.declaration,   "Go to declaration")
          map("gi",         tele.lsp_implementations,  "Go to implementation")
          map("gy",         tele.lsp_type_definitions, "Go to type definition")
          map("gr",         tele.lsp_references,       "Find all references")
          map("K",          vim.lsp.buf.hover,         "Hover docs")
          map("<leader>rn", vim.lsp.buf.rename,        "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action,   "Code action")
          map("<leader>k",  vim.diagnostic.open_float, "Show diagnostic")
          map("[d",         vim.diagnostic.goto_prev,  "Prev diagnostic")
          map("]d",         vim.diagnostic.goto_next,  "Next diagnostic")
          map("<leader>F",  function() vim.lsp.buf.format({ async = true }) end, "Format buffer")
        end,
      })

      -- Diagnostic appearance
      vim.diagnostic.config({
        virtual_text     = { prefix = "●" },
        signs            = true,
        underline        = true,
        update_in_insert = false,
        float            = { border = "rounded", source = true },
        severity_sort    = true,
      })

      -- Gutter signs
      local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
      for type, icon in pairs(signs) do
        local hl = "DiagnosticSign" .. type
        vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
      end
    end,
  },

  -- ── Completion ──────────────────────────────────────────────
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp     = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args) luasnip.lsp_expand(args.body) end,
        },
        window = {
          completion    = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-k>"]     = cmp.mapping.select_prev_item(),
          ["<C-j>"]     = cmp.mapping.select_next_item(),
          ["<C-b>"]     = cmp.mapping.scroll_docs(-4),
          ["<C-f>"]     = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"]     = cmp.mapping.abort(),
          ["<CR>"]      = cmp.mapping.confirm({ select = false }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
            else fallback() end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then luasnip.jump(-1)
            else fallback() end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp", priority = 1000 },
          { name = "luasnip",  priority = 750 },
          { name = "buffer",   priority = 500 },
          { name = "path",     priority = 250 },
        }),
      })
    end,
  },
}
