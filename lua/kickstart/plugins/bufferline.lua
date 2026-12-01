vim.pack.add({
  'https://github.com/nvim-tree/nvim-web-devicons',
  { src = 'https://github.com/akinsho/bufferline.nvim', version = vim.version.range('*') },
})

require('bufferline').setup {
  options = {
    diagnostics = 'nvim_lsp',
    offsets = {
      { filetype = 'neo-tree', text = 'Explorer', highlight = 'Directory', separator = true },
    },
  },
}

vim.keymap.set('n', '<S-l>', '<cmd>BufferLineCycleNext<cr>', { desc = 'Next buffer' })
vim.keymap.set('n', '<S-h>', '<cmd>BufferLineCyclePrev<cr>', { desc = 'Prev buffer' })
vim.keymap.set('n', '<leader>bp', '<cmd>BufferLinePick<cr>', { desc = 'Pick buffer' })
vim.keymap.set('n', '<leader>bo', '<cmd>BufferLineCloseOthers<cr>', { desc = 'Close other buffers' })
