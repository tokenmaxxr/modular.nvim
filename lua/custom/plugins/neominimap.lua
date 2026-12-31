local function gh(repo)
  return 'https://github.com/' .. repo
end

-- `vim.g.neominimap` and 'sidescrolloff' must be set before the plugin loads.

-- The following options are recommended when layout == "float"
-- vim.opt.wrap = false
vim.opt.sidescrolloff = 36 -- Set a large value

--- Put your configuration here
---@type Neominimap.UserConfig
vim.g.neominimap = {
  auto_enable = true,
  -- layout = 'split', -- Use split instead of float
  -- split = {
  --   minimap_width = 15, ---@type integer
  --   fix_width = false, ---@type boolean
  --   close_if_last_window = true, ---@type boolean
  --   persist = true, ---@type boolean
  -- },
  float = {
    minimap_width = 10, ---@type integer
    fix_width = false, ---@type boolean
    close_if_last_window = true, ---@type boolean
    persist = false, ---@type boolean -- Disable minimap when window is closed (autoclose)
  },
  click = {
    -- Enable mouse click on the minimap
    enabled = true, ---@type boolean
    -- Automatically switch focus to the minimap when clicked
    auto_switch_focus = false, ---@type boolean
  },
}

vim.pack.add { { src = gh 'Isrothy/neominimap.nvim', version = vim.version.range '3.x' } }

-- Global Minimap Controls
vim.keymap.set('n', '<leader>nm', '<cmd>Neominimap Toggle<cr>', { desc = 'Toggle global minimap' })
vim.keymap.set('n', '<leader>no', '<cmd>Neominimap Enable<cr>', { desc = 'Enable global minimap' })
vim.keymap.set('n', '<leader>nc', '<cmd>Neominimap Disable<cr>', { desc = 'Disable global minimap' })
vim.keymap.set('n', '<leader>nr', '<cmd>Neominimap Refresh<cr>', { desc = 'Refresh global minimap' })

-- Window-Specific Minimap Controls
vim.keymap.set('n', '<leader>nwt', '<cmd>Neominimap WinToggle<cr>', { desc = 'Toggle minimap for current window' })
vim.keymap.set('n', '<leader>nwr', '<cmd>Neominimap WinRefresh<cr>', { desc = 'Refresh minimap for current window' })
vim.keymap.set('n', '<leader>nwo', '<cmd>Neominimap WinEnable<cr>', { desc = 'Enable minimap for current window' })
vim.keymap.set('n', '<leader>nwc', '<cmd>Neominimap WinDisable<cr>', { desc = 'Disable minimap for current window' })

-- Tab-Specific Minimap Controls
vim.keymap.set('n', '<leader>ntt', '<cmd>Neominimap TabToggle<cr>', { desc = 'Toggle minimap for current tab' })
vim.keymap.set('n', '<leader>ntr', '<cmd>Neominimap TabRefresh<cr>', { desc = 'Refresh minimap for current tab' })
vim.keymap.set('n', '<leader>nto', '<cmd>Neominimap TabEnable<cr>', { desc = 'Enable minimap for current tab' })
vim.keymap.set('n', '<leader>ntc', '<cmd>Neominimap TabDisable<cr>', { desc = 'Disable minimap for current tab' })

-- Buffer-Specific Minimap Controls
vim.keymap.set('n', '<leader>nbt', '<cmd>Neominimap BufToggle<cr>', { desc = 'Toggle minimap for current buffer' })
vim.keymap.set('n', '<leader>nbr', '<cmd>Neominimap BufRefresh<cr>', { desc = 'Refresh minimap for current buffer' })
vim.keymap.set('n', '<leader>nbo', '<cmd>Neominimap BufEnable<cr>', { desc = 'Enable minimap for current buffer' })
vim.keymap.set('n', '<leader>nbc', '<cmd>Neominimap BufDisable<cr>', { desc = 'Disable minimap for current buffer' })

---Focus Controls
vim.keymap.set('n', '<leader>nf', '<cmd>Neominimap Focus<cr>', { desc = 'Focus on minimap' })
vim.keymap.set('n', '<leader>nu', '<cmd>Neominimap Unfocus<cr>', { desc = 'Unfocus minimap' })
vim.keymap.set('n', '<leader>ns', '<cmd>Neominimap ToggleFocus<cr>', { desc = 'Switch focus on minimap' })
