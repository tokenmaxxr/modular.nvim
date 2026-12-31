local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'HiPhish/rainbow-delimiters.nvim' }

-- Use the plain query for every language; the plugin's default for JavaScript also colors JSX tags.
vim.g.rainbow_delimiters = { query = { [''] = 'rainbow-delimiters' } }
