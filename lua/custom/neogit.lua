vim.pack.add { 'https://github.com/NeogitOrg/neogit' }

-- Dark enough for syntax colors to stay readable on top
local diff_add_bg = '#32361a'
local diff_delete_bg = '#3c1f1e'

-- Fold the diff of the file under the cursor, from any line in it.
-- Pressing `zc` twice looks the same, but Neogit then forgets that the file is
-- folded and opens it again on the next redraw.
local function close_file_diff()
  local status = require('neogit.buffers.status').instance()
  if not status then return end

  local file = status.buffer.ui:get_component_under_cursor(function(c) return c.options.foldable and c.options.filename end)
  if not file then return end

  local row = file:row_range_abs()
  vim.api.nvim_win_set_cursor(0, { row, 0 })
  if not file.options.folded and vim.fn.foldclosed(row) == -1 then vim.cmd 'normal! zc' end
  file.options.folded = true
end

require('neogit').setup {
  treesitter_diff_highlight = true,
  highlight = {
    red = '#fb4934',
    line_green = diff_add_bg,
    line_red = diff_delete_bg,
  },
  mappings = {
    status = {
      ['<s-tab>'] = close_file_diff,
    },
  },
}

-- Gruvbox defines these itself, so Neogit's palette does not reach them
vim.api.nvim_set_hl(0, 'NeogitDiffAdd', { bg = diff_add_bg })
vim.api.nvim_set_hl(0, 'NeogitDiffDelete', { bg = diff_delete_bg })

vim.keymap.set('n', '<leader>gg', '<cmd>Neogit<CR>', { desc = 'Open Neogit' })
