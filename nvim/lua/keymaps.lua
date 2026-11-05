vim.g.mapleader = " "
vim.g.user_emmet_leader_key = "<C-E>"

-- source
vim.keymap.set('n', '<leader>u', ':update<CR> :source<CR>')

-- update
vim.keymap.set("n", "<leader>pu", function()
	vim.pack.update()
end, { desc = "Update plugins" })

-- oil
vim.keymap.set('n', '<leader>e', ':Oil<CR>')

-- mini.pick
vim.keymap.set('n', '<leader>ff', ':Pick files<CR>')
vim.keymap.set('n', '<leader>fg', ':Pick grep<CR>')

-- mini.pick help
vim.keymap.set('n', '<leader>h', ':Pick help<CR>')

-- mason
vim.keymap.set('n', '<leader>m', ':Mason<CR>')

-- format
vim.keymap.set('n', '<leader>lf', function()
    require('conform').format({ async = true, lsp_format = 'fallback' })
end)

-- delete without saving
vim.keymap.set('n', 'x', '"_x')

-- clear highlights (search)
vim.keymap.set("n", "<leader>ch", ":nohl<CR>")

-- center after search
vim.keymap.set('n', 'n', 'nzzzv')
vim.keymap.set('n', 'N', 'Nzzzv')

-- ctrl backspace
vim.keymap.set("i", "<c-bs>", "<C-W>", { noremap = true, silent = true })
