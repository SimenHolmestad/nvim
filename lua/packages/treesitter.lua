return {
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').install {
        'bash',
        'c',
        'diff',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'query',
        'vim',
        'vimdoc',
        'gitcommit',
        'javascript',
        'typescript',
        'tsx',
        'json',
        'yaml',
        'python',
        'terraform',
        'hcl',
        'c_sharp',
      }

      -- Start treesitter highlighting for any filetype with an installed parser (no-op otherwise).
      vim.api.nvim_create_autocmd('FileType', {
        callback = function(event)
          pcall(vim.treesitter.start, event.buf)
        end,
      })
    end,
  },

  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    config = function()
      require('nvim-treesitter-textobjects').setup { select = { lookahead = true } }

      local select = require 'nvim-treesitter-textobjects.select'
      for keys, capture in pairs {
        ['af'] = '@function.outer',
        ['if'] = '@function.inner',
        ['ac'] = '@conditional.outer',
        ['ic'] = '@conditional.inner',
        ['aC'] = '@class.outer',
        ['iC'] = '@class.inner',
      } do
        vim.keymap.set({ 'x', 'o' }, keys, function()
          select.select_textobject(capture, 'textobjects')
        end, { desc = 'Treesitter ' .. capture })
      end
    end,
  },
}
