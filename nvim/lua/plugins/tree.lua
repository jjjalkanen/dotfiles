-- File tree: nvim-tree
-- Toggle:            <leader>e   or   <C-n>
-- Reveal current file: <leader>E
return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      -- Disable netrw so nvim-tree handles directory arguments
      vim.g.loaded_netrw       = 1
      vim.g.loaded_netrwPlugin = 1

      require("nvim-tree").setup({
        sort = { sorter = "case_sensitive" },

        view = {
          width = 35,
          side  = "left",
          -- Mouse: click to select, double-click to open
          number         = false,
          relativenumber = false,
        },

        renderer = {
          group_empty     = true,   -- collapse single-child directories
          highlight_git   = true,
          highlight_opened_files = "name",
          icons = {
            git_placement = "after",
            show = { file = true, folder = true, folder_arrow = true, git = true },
          },
          indent_markers = { enable = true },
        },

        filters = {
          dotfiles = false,  -- show hidden files
          custom   = { "^.git$" },
        },

        git = {
          enable  = true,
          ignore  = false,   -- show git-ignored files (dimmed)
          timeout = 400,
        },

        -- Tree follows the file you're currently editing
        update_focused_file = {
          enable      = true,
          update_root = false,
        },

        -- Sync root with cwd when you :cd
        sync_root_with_cwd  = true,
        respect_buf_cwd     = true,

        actions = {
          open_file = {
            quit_on_open  = false,        -- keep tree open after opening a file
            window_picker = { enable = true },
          },
        },

        on_attach = function(bufnr)
          local api = require("nvim-tree.api")
          -- Load all default mappings first
          api.config.mappings.default_on_attach(bufnr)

          local function opts(desc)
            return { desc = "nvim-tree: " .. desc, buffer = bufnr, nowait = true }
          end

          -- Override: single Enter opens file (default is also Enter, but be explicit)
          vim.keymap.set("n", "<CR>", api.node.open.edit, opts("Open"))
          -- 'h' collapses a directory; 'l' opens/enters it (vim-style)
          vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Collapse dir"))
          vim.keymap.set("n", "l", api.node.open.edit,             opts("Open / expand"))
        end,
      })

    end,
  },
}
