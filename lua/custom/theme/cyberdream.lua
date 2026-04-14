-- Set dark mode for themes
vim.o.background = 'dark'

return {
  'scottmckendry/cyberdream.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    require('cyberdream').setup {
      variant = 'auto',
      transparent = true,
      terminal_colors = false,
      borderless_pickers = false,
      hide_fillchars = true,
      cache = true,

      overrides = function(c)
        return {
          CursorLine = { bg = c.bg },
          CursorLineNr = { fg = c.magenta },
        }
      end,

      extensions = {
        default = true,
        base = true,
      },
    }

    vim.cmd 'colorscheme cyberdream'
  end,
}
