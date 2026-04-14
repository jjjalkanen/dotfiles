-- Fuzzy finder: Telescope
-- <leader>ff  find files          <leader>fg  grep in project
-- <leader>/   search in buffer    <leader>fb  open buffers
-- <leader>fs  LSP symbols         <leader>fr  find all references
return {
  {
    "nvim-telescope/telescope.nvim",
    branch       = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- Optional but highly recommended: compiled fzf sorter (much faster)
      -- Requires `make` and a C compiler (cc/gcc)
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local telescope = require("telescope")
      local actions   = require("telescope.actions")

      telescope.setup({
        defaults = {
          path_display = { "truncate" },
          -- Results layout: wider preview
          layout_strategy = "horizontal",
          layout_config   = { preview_width = 0.5 },
          file_ignore_patterns = { "^.git/", "node_modules/", "__pycache__/", "target/debug/" },
          mappings = {
            i = {
              ["<C-j>"]   = actions.move_selection_next,
              ["<C-k>"]   = actions.move_selection_previous,
              ["<C-q>"]   = actions.send_selected_to_qflist + actions.open_qflist,
              ["<Esc>"]   = actions.close,
              ["<C-u>"]   = false,  -- clear prompt (default readline)
            },
          },
        },
        pickers = {
          find_files = {
            hidden = true,              -- include dotfiles
            follow = true,              -- follow symlinks
          },
          live_grep = {
            additional_args = { "--hidden", "--glob=!.git" },
          },
          lsp_references = {
            show_line       = false,
            include_current_line = false,
          },
        },
      })

      -- Load the faster fzf sorter if it compiled successfully
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
