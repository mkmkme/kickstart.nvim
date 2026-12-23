vim.pack.add { 'https://github.com/NeogitOrg/neogit' }

-- Dark enough for syntax colors to stay readable on top
local diff_add_bg = '#32361a'
local diff_delete_bg = '#3c1f1e'

require('neogit').setup {
  treesitter_diff_highlight = true,
  highlight = {
    red = '#fb4934',
    line_green = diff_add_bg,
    line_red = diff_delete_bg,
  },
}

-- Gruvbox defines these itself, so Neogit's palette does not reach them
vim.api.nvim_set_hl(0, 'NeogitDiffAdd', { bg = diff_add_bg })
vim.api.nvim_set_hl(0, 'NeogitDiffDelete', { bg = diff_delete_bg })

vim.keymap.set('n', '<leader>gg', '<cmd>Neogit<CR>', { desc = 'Open Neogit' })
