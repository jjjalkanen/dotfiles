-- Git integration: gitsigns
-- <leader>gb   blame current line (popup)
-- <leader>gB   blame whole file (full buffer)
-- <leader>tb   toggle inline blame at end of line
-- <leader>gp   preview hunk diff
-- ]c / [c      jump to next/prev changed hunk
return {
  {
    "lewis6991/gitsigns.nvim",
    event  = { "BufReadPre", "BufNewFile" },
    config = function()
      require("gitsigns").setup({
        signs = {
          add          = { text = "▎" },
          change       = { text = "▎" },
          delete       = { text = "" },
          topdelete    = { text = "" },
          changedelete = { text = "▎" },
          untracked    = { text = "▎" },
        },

        -- Inline blame (eol) — off by default, toggle with <leader>tb
        current_line_blame = false,
        current_line_blame_opts = {
          virt_text     = true,
          virt_text_pos = "eol",
          delay         = 600,
          ignore_whitespace = false,
        },
        current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> • <summary>",

        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns

          local function map(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
          end

          -- Hunk navigation (]c / [c defined in keymaps.lua as commands)
          map("n", "]c", function()
            if vim.wo.diff then vim.cmd.normal({ "]c", bang = true })
            else gs.next_hunk() end
          end, "Next hunk")

          map("n", "[c", function()
            if vim.wo.diff then vim.cmd.normal({ "[c", bang = true })
            else gs.prev_hunk() end
          end, "Prev hunk")

          -- Hunk actions
          map("n", "<leader>gp", gs.preview_hunk,              "Preview hunk")
          map("n", "<leader>gr", gs.reset_hunk,                "Reset hunk")
          map("n", "<leader>gR", gs.reset_buffer,              "Reset buffer")
          map("n", "<leader>ga", gs.stage_hunk,                "Stage hunk")

          -- Blame
          map("n", "<leader>gb", gs.blame_line,                "Blame line (popup)")
          map("n", "<leader>gB", function() gs.blame_line({ full = true }) end, "Blame line (full)")
          map("n", "<leader>tb", gs.toggle_current_line_blame, "Toggle inline blame")

          -- Diff
          map("n", "<leader>gd", gs.diffthis,                  "Diff this")
        end,
      })
    end,
  },
}
