local github = 'https://github.com/'
local plugins = {
  'MunifTanjim/nui.nvim',
  'folke/noice.nvim',
  'nvzone/volt',
  'nvzone/floaterm',
  'pmizio/typescript-tools.nvim',
  'nvim-tree/nvim-web-devicons',
  'nvim-lualine/lualine.nvim',
  'zbirenbaum/copilot.lua',
}
vim.pack.add(vim.tbl_map(function(plugin) return github .. plugin end, plugins))

require('noice').setup {
  lsp = {
    override = {
      ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
      ['vim.lsp.util.stylize_markdown'] = true,
    },
  },
  presets = { command_palette = true, long_message_to_split = true },
}

require('floaterm').setup { border = true }
vim.keymap.set('n', '<leader>t', '<cmd>FloatermToggle<CR>', { desc = 'Toggle floating terminal' })
vim.keymap.set('t', '<C-\\>', '<C-\\><C-n>', { desc = 'Exit terminal insert mode' })
vim.keymap.set('n', '<leader>dd', vim.diagnostic.open_float, { desc = 'Show line diagnostics' })
vim.keymap.set('n', 'gn', '<cmd>bnext<CR>', { desc = 'Go to next buffer' })
vim.keymap.set('n', 'gb', '<cmd>bprevious<CR>', { desc = 'Go to previous buffer' })
vim.keymap.set('n', '<leader>bd', function()
  local current = vim.api.nvim_get_current_buf()
  for _, buffer in ipairs(vim.api.nvim_list_bufs()) do
    if buffer ~= current and vim.bo[buffer].buflisted and not vim.bo[buffer].modified and vim.bo[buffer].buftype == '' then
      vim.api.nvim_buf_delete(buffer, {})
    end
  end
end, { desc = 'Close other unmodified file buffers' })

vim.keymap.set('n', '<C-S-h>', '<C-w>H', { desc = 'Move window to the left' })
vim.keymap.set('n', '<C-S-l>', '<C-w>L', { desc = 'Move window to the right' })
vim.keymap.set('n', '<C-S-j>', '<C-w>J', { desc = 'Move window down' })
vim.keymap.set('n', '<C-S-k>', '<C-w>K', { desc = 'Move window up' })

if vim.fn.executable 'node' == 1 then
  require('custom.plugins.copilot')[1].config()
  local provider = require 'typescript-tools.tsserver_provider'
  local npm_root_params = provider.make_npm_root_params
  if npm_root_params and vim.fn.executable 'pnpm' == 1 then
    function provider:make_npm_root_params()
      local lockfile = vim.fs.find({ 'pnpm-workspace.yaml', 'pnpm-lock.yaml' }, {
        upward = true,
        path = tostring(self.root_dir),
      })
      if lockfile[1] then return 'pnpm', { 'root', '-g' } end
      return npm_root_params(self)
    end
  end
  require('typescript-tools').setup {
    single_file_support = true,
    settings = {
      separate_diagnostic_server = true,
      expose_as_code_action = { 'add_missing_imports', 'remove_unused', 'organize_imports' },
      complete_function_calls = false,
      code_lens = 'all',
      jsx_close_tag = { enable = true, filetypes = { 'typescriptreact' } },
    },
  }
end

require('lualine').setup(require('custom.plugins.lualine').opts())
