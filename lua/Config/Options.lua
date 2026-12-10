local bgColor = "#1A1A1D"

vim.api.nvim_set_hl(0, 'Normal', {bg = bgColor})
vim.api.nvim_set_hl(0, 'NormalFloat', {bg = bgColor})
vim.api.nvim_set_hl(0, 'NormalNC', {bg = bgColor})
vim.api.nvim_set_hl(0, 'SignColumn', {bg = bgColor})
vim.api.nvim_set_hl(0, 'EndOfBuffer', {bg = bgColor})
vim.api.nvim_set_hl(0, 'LineNr', {bg = bgColor})
vim.api.nvim_set_hl(0, 'CursorLineNr', {bg = bgColor})

vim.opt.tabstop = 6
vim.opt.shiftwidth = 6
vim.opt.expandtab = false
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.autochdir = true
