return {
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').setup {}

      -- Install parsers (downloads if missing, skips already-installed ones)
      local parsers = { 'bash', 'c', 'diff', 'dockerfile', 'html', 'java', 'javascript', 'kotlin', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'python', 'query', 'rust', 'sql', 'swift', 'typescript', 'vim', 'vimdoc' }
      local ts = require 'nvim-treesitter'
      for _, parser in ipairs(parsers) do
        ts.install(parser)
      end

      -- Enable treesitter highlighting and indent for all filetypes
      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
