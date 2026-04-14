-- return {
--   { 'github/copilot.vim' },
-- }
-- vim.api.nvim_create_autocmd('User', {
--   pattern = 'BlinkCmpMenuClose',
--   callback = function()
--     vim.b.copilot_suggestion_hidden = true
--   end,
-- })

return {
  {
    'zbirenbaum/copilot.lua',
    cmd = 'Copilot',
    event = 'InsertEnter',
    config = function()
      require('copilot').setup {
        auto_refresh = true,
        suggestion = {
          auto_trigger = true,
          keymap = {
            accept = '<C-\\>',
            next = '<M-]>',
            prev = '<M-[>',
            dismiss = '<C-c>',
          },
        },
      }
    end,
  },
  -- { 'giuxtaposition/blink-cmp-copilot', after = { 'copilot.lua' } },
  -- {
  --   'zbirenbaum/copilot-cmp',
  --   after = { 'copilot.lua', 'nvim-cmp' },
  --   config = function()
  --     require('copilot_cmp').setup()
  --   end,
  -- },

  -- {
  --   'CopilotC-Nvim/CopilotChat.nvim',
  --   dependencies = {
  --     { 'nvim-lua/plenary.nvim', branch = 'master' },
  --   },
  --   build = 'make tiktoken',
  --   opts = {
  --     -- See Configuration section for options
  --   },
  -- },
}
