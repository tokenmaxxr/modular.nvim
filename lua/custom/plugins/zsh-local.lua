-- Treat *.local files (.zshrc.local, .aliases.local, ...) as zsh
vim.filetype.add {
  pattern = { ['.*%.local'] = 'zsh' },
}
