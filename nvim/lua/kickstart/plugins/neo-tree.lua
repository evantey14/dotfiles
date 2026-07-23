-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

return {
  'nvim-neo-tree/neo-tree.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons', -- not strictly required, but recommended
    'MunifTanjim/nui.nvim',
  },
  lazy = false,
  keys = {
    { '\\', ':Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
    { '<C-t>', ':Neotree toggle<CR>', desc = 'NeoTree toggle', silent = true },
  },
  opts = {
    window = {
      width = 30,
    },
    filesystem = {
      filtered_items = {
        hide_dotfiles = false, -- show dotfiles in the tree (gitignored files stay hidden)
      },
      window = {
        mappings = {
          ['\\'] = 'close_window',
          ['<C-t>'] = 'close_window',
          ['T'] = 'open_tabnew',
        },
      },
    },
  },
}
