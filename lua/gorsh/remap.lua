-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = ","
vim.g.maplocalleader = "\\"

-- https://github.com/ThePrimeagen/init.lua/blob/master/lua/theprimeagen/remap.lua

-- "n" below means normal mode.
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex) -- this is what primeagen uses

-- From https://www.youtube.com/watch?v=o7PnaiwPHiY
vim.keymap.set('n', '<C-l>', '<cmd>bn<CR>', { silent = true, desc = 'Next buffer' })
vim.keymap.set('n', '<C-h>', '<cmd>bp<CR>', { silent = true, desc = 'Previous buffer' })


vim.keymap.set('n', '<leader>gf', vim.lsp.buf.format, {})


-- From https://www.youtube.com/watch?v=VljhZ0e9zGE
-- vim.keymap.set('n', '<leader>n', ':bn<CR>')
-- vim.keymap.set('n', '<leader>p', ':bp<CR>')
-- vim.keymap.set('n', '<leader>x', ':bd<CR>')
-- vim.keymap.set({'n', 'v'}, "<leader>/", ':CommentToggle<CR>')
-- # I think this can also be '"+y'
-- # But I'm sure [[ ]] reads better :)
-- vim.keymap.set({'n', 'v'}, '<leader>y', [["+y]]) # I think this can also be '"+y'
