-- ============================================================
-- init.lua — lean Neovim config for Claude Code + tmux
-- Plugin manager: lazy.nvim (the manager, NOT the LazyVim framework)
-- ============================================================

-- Bootstrap lazy.nvim on first launch
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Leader must be set before plugins load
vim.g.mapleader      = " "
vim.g.maplocalleader = "\\"

require("options")
require("lazy").setup("plugins", {
  change_detection = { notify = false },  -- no "config changed" popup
  ui = { border = "rounded" },
})
require("keymaps")
