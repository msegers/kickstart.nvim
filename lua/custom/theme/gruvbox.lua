return {
  -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
  'ellisonleao/gruvbox.nvim',
  opts = {
    pallette_overrides = {},
  },
  priority = 1000, -- Make sure to load this before all the other start plugins.
  config = function()
    require('gruvbox').setup {
      contrast = 'hard',
      palette_overrides = {
        -- bg
        dark0_hard = '#000000',
        -- active line, popovers, debug line
        dark1 = '#222222',
        -- used in modals e.g. autocomplete
        dark2 = '#333333',
        -- borders and selection
        dark3 = '#555555',
        -- line numbers
        dark4 = '#444444',
      },
    }
    -- Load the colorscheme here.
    vim.cmd.colorscheme 'gruvbox'
  end,
}
