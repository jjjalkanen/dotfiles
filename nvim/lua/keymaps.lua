-- keymaps.lua — core keymaps (plugin keymaps live in their plugin files)
local map = vim.keymap.set

-- ── Editing ──────────────────────────────────────────────────
-- Quick escape from insert
map("i", "jk", "<Esc>")

-- Stay in visual mode after indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Move selected lines up/down
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Don't clobber clipboard when pasting over a selection
map("v", "p", '"_dP')

-- ── Navigation ───────────────────────────────────────────────
-- Keep cursor centred when jumping half-pages or cycling search hits
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n",     "nzzzv")
map("n", "N",     "Nzzzv")

-- Window navigation (non-conflicting with tmux Ctrl-b prefix)
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to window below" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to window above" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Ctrl+click: go to definition.  Ctrl+O (built-in) jumps back.
map("n", "<C-LeftMouse>", "<LeftMouse><cmd>lua vim.lsp.buf.definition()<CR>",
  { desc = "Go to definition (Ctrl+click)" })

-- ── Search ───────────────────────────────────────────────────
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- ── File tree ────────────────────────────────────────────────
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>",   { desc = "Toggle file tree" })
map("n", "<leader>E", "<cmd>NvimTreeFindFile<CR>", { desc = "Reveal file in tree" })

-- ── Telescope ────────────────────────────────────────────────
-- Files & text
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>",                    { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>",                     { desc = "Grep in project" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>",                       { desc = "Open buffers" })
map("n", "<leader>/",  "<cmd>Telescope current_buffer_fuzzy_find<CR>",     { desc = "Search in file" })

-- Symbols & references (LSP-powered)
map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>",          { desc = "Symbols in file" })
map("n", "<leader>fS", "<cmd>Telescope lsp_workspace_symbols<CR>",         { desc = "Symbols in workspace" })
map("n", "<leader>fr", "<cmd>Telescope lsp_references<CR>",                { desc = "All references" })
map("n", "<leader>fd", "<cmd>Telescope diagnostics<CR>",                   { desc = "Diagnostics" })

-- Git
map("n", "<leader>gc", "<cmd>Telescope git_commits<CR>",                   { desc = "Git commits" })
map("n", "<leader>gs", "<cmd>Telescope git_status<CR>",                    { desc = "Git status" })

-- ── Git blame (gitsigns) ─────────────────────────────────────
map("n", "<leader>gb", "<cmd>Gitsigns blame_line<CR>",               { desc = "Blame current line" })
map("n", "<leader>gB", "<cmd>Gitsigns blame<CR>",                    { desc = "Blame whole file" })
map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>",             { desc = "Preview hunk" })
map("n", "<leader>tb", "<cmd>Gitsigns toggle_current_line_blame<CR>",{ desc = "Toggle inline blame" })
map("n", "]c",         "<cmd>Gitsigns next_hunk<CR>",                { desc = "Next git hunk" })
map("n", "[c",         "<cmd>Gitsigns prev_hunk<CR>",                { desc = "Prev git hunk" })

-- ── Misc ─────────────────────────────────────────────────────
-- Quickly open lazy UI
map("n", "<leader>L", "<cmd>Lazy<CR>", { desc = "Lazy plugin manager" })
-- Open Mason (LSP installer)
map("n", "<leader>M", "<cmd>Mason<CR>", { desc = "Mason LSP manager" })
