local function gh(repo)
  return 'https://github.com/' .. repo
end

vim.pack.add { gh 'HiPhish/rainbow-delimiters.nvim' }

local rainbow = require 'rainbow-delimiters'
vim.g.rainbow_delimiters = {
  strategy = {
    [''] = function(bufnr)
      local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
      if not ok or not parser then
        return nil
      end
      return rainbow.strategy.global
    end,
  },
  query = {
    [''] = 'rainbow-delimiters',
  },
  highlight = {
    'RainbowDelimiterRed',
    'RainbowDelimiterYellow',
    'RainbowDelimiterBlue',
    'RainbowDelimiterOrange',
    'RainbowDelimiterGreen',
    'RainbowDelimiterViolet',
    'RainbowDelimiterCyan',
  },
}
