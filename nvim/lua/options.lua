local o = vim.opt

-- Line numbers
o.number         = true
o.relativenumber = true

-- Indentation (per-filetype overrides go in after/ftplugin/)
o.tabstop     = 4
o.shiftwidth  = 4
o.expandtab   = true
o.smartindent = true

-- Search
o.ignorecase = true
o.smartcase  = true   -- case-sensitive when query has uppercase
o.hlsearch   = true
o.incsearch  = true

-- Appearance
o.termguicolors = true
o.signcolumn    = "yes"    -- always show, prevents layout shifts
o.colorcolumn   = "100"
o.wrap          = false
o.scrolloff     = 8        -- keep 8 lines above/below cursor
o.sidescrolloff = 8
o.cursorline    = true

-- Splits open naturally
o.splitright = true
o.splitbelow = true

-- Persistent undo, no swap/backup clutter
o.swapfile = false
o.backup   = false
o.undofile = true
o.undodir  = vim.fn.stdpath("data") .. "/undo"

-- Mouse — enables Ctrl+click for go-to-definition, tree interaction
o.mouse      = "a"
o.mousemodel = "extend"

-- Sync with system clipboard
o.clipboard = "unnamedplus"

-- Faster UI response (gitsigns, LSP hover)
o.updatetime = 250
o.timeoutlen = 300

-- Completion menu
o.completeopt = "menuone,noselect"

-- Suppress "Pattern not found", ins-completion messages, intro screen
o.shortmess:append("cI")

-- Show invisible chars subtly
o.list      = true
o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Better diff
o.diffopt:append("linematch:60")
