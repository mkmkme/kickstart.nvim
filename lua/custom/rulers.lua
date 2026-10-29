vim.opt.colorcolumn = '80,120'

vim.api.nvim_create_autocmd({ 'FileType', 'BufWinEnter' }, {
  group = vim.api.nvim_create_augroup('custom-rulers', { clear = true }),
  callback = function(event)
    local filetype = vim.bo[event.buf].filetype
    local buftype = vim.bo[event.buf].buftype
    local excluded_filetypes = {
      'neo-tree', 'NeogitStatus', 'lspinfo', 'packer', 'checkhealth',
      'help', 'man', 'TelescopePrompt', 'TelescopeResults',
    }
    local excluded_buftypes = { 'nofile', 'quickfix', 'terminal', 'prompt' }

    if vim.tbl_contains(excluded_filetypes, filetype) or vim.tbl_contains(excluded_buftypes, buftype) then
      vim.opt_local.colorcolumn = ''
    elseif filetype == 'gitcommit' or filetype == 'NeogitCommitMessage' then
      vim.opt_local.colorcolumn = '72'
    else
      vim.opt_local.colorcolumn = '80,120'
    end
  end,
})
