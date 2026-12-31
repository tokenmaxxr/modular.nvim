local function gh(repo)
  return 'https://github.com/' .. repo
end

-- [[ Configure Treesitter ]]
--  Used to highlight, edit, and navigate code
--
--  See `:help nvim-treesitter-intro`

-- NOTE: You can also specify a branch or a specific commit
vim.pack.add { { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' } }

-- Ensure basic parsers are installed
local parsers = {
  'bash',
  'c',
  'diff',
  'dockerfile',
  'html',
  'java',
  'javascript',
  'kotlin',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'python',
  'query',
  'rust',
  'sql',
  'swift',
  'typescript',
  'vim',
  'vimdoc',
}
local startup_install = require('nvim-treesitter').install(parsers)

-- Running installs by language. Asking nvim-treesitter to install a language that is
-- already being installed blocks Neovim, so wait for the running install instead.
local installing = {}
for _, parser in ipairs(parsers) do
  installing[parser] = startup_install
end
startup_install:await(function()
  installing = {}
end)

---@param buf integer
---@param language string
local function treesitter_try_attach(buf, language)
  -- Check if the buffer is valid (might not be after install completes)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end

  -- Check if a parser exists and load it, then enable syntax highlighting and other treesitter
  -- features. Protected, because a parser that doesn't match its queries raises an error.
  local ok, added = pcall(vim.treesitter.language.add, language)
  if not ok or not added or not pcall(vim.treesitter.start, buf, language) then
    return
  end

  -- Enable treesitter based folds
  -- For more info on folds see `:help folds`
  -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
  -- vim.wo.foldmethod = 'expr'

  -- Check if treesitter indentation is available for this language, and if so enable it
  -- in case there is no indent query, the indentexpr will fallback to the vim's built in one
  local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil

  -- Enable treesitter based indentation
  if has_indent_query then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

local available_parsers = require('nvim-treesitter').get_available()
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    local buf, filetype = args.buf, args.match

    local language = vim.treesitter.language.get_lang(filetype)
    if not language then
      return
    end

    local installed_parsers = require('nvim-treesitter').get_installed 'parsers'

    if vim.tbl_contains(installed_parsers, language) then
      -- Enable the parser if it is already installed
      treesitter_try_attach(buf, language)
    elseif vim.tbl_contains(available_parsers, language) then
      -- If a parser is available in `nvim-treesitter`, auto-install it and enable it after the installation is done
      installing[language] = installing[language] or require('nvim-treesitter').install(language)
      installing[language]:await(function()
        installing[language] = nil
        treesitter_try_attach(buf, language)
      end)
    else
      -- Try to enable treesitter features in case the parser exists but is not available from `nvim-treesitter`
      treesitter_try_attach(buf, language)
    end
  end,
})

-- vim: ts=2 sts=2 sw=2 et
