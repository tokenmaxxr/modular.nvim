local function gh(repo)
  return 'https://github.com/' .. repo
end

-- Only use the keymaps below, not the plugin's own. Its terminal-mode ones (set
-- inside tmux) are written for Vim and type `:TmuxNavigate...` into the shell in Neovim.
vim.g.tmux_navigator_no_mappings = 1

vim.pack.add { gh 'christoomey/vim-tmux-navigator' }

-- These replace the split navigation keymaps from lua/keymaps.lua
vim.keymap.set('n', '<c-h>', '<cmd>TmuxNavigateLeft<cr>')
vim.keymap.set('n', '<c-j>', '<cmd>TmuxNavigateDown<cr>')
vim.keymap.set('n', '<c-k>', '<cmd>TmuxNavigateUp<cr>')
vim.keymap.set('n', '<c-l>', '<cmd>TmuxNavigateRight<cr>')
vim.keymap.set('n', '<c-\\>', '<cmd>TmuxNavigatePrevious<cr>')
