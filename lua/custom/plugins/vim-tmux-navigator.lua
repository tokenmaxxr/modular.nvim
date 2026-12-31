local function gh(repo) return 'https://github.com/' .. repo end

-- Only use the keymaps below, not the plugin's own. Its terminal-mode ones (set
-- inside tmux) are written for Vim and type `:TmuxNavigate...` into the shell in Neovim.
vim.g.tmux_navigator_no_mappings = 1

vim.pack.add { gh 'christoomey/vim-tmux-navigator' }

-- These replace the split navigation keymaps from lua/keymaps.lua
vim.keymap.set('n', '<c-h>', '<cmd>TmuxNavigateLeft<cr>')
vim.keymap.set('n', '<c-j>', '<cmd>TmuxNavigateDown<cr>')
vim.keymap.set('n', '<c-k>', '<cmd>TmuxNavigateUp<cr>')
-- Treat the minimap split as the right edge: skip it and go to the next tmux pane
vim.keymap.set('n', '<c-l>', function()
  local right = vim.fn.win_getid(vim.fn.winnr 'l')
  if vim.bo[vim.api.nvim_win_get_buf(right)].filetype ~= 'neominimap' then return vim.cmd 'TmuxNavigateRight' end
  if vim.env.TMUX then vim.fn.system { 'tmux', 'select-pane', '-R' } end
end, { desc = 'Move focus to the right window, skipping the minimap' })
vim.keymap.set('n', '<c-\\>', '<cmd>TmuxNavigatePrevious<cr>')
