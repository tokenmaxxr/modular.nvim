-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

local function gh(repo)
  return 'https://github.com/' .. repo
end

vim.pack.add {
  { src = gh 'nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  gh 'nvim-lua/plenary.nvim',
  gh 'MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', ':Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup {
  close_if_last_window = true, -- Set to true to close Neo-tree if it's the last window
  filesystem = {
    follow_current_file = {
      enabled = true,
    },
    window = {
      mappings = {
        ['\\'] = 'close_window',
        -- Focus the tab that already has the file, or open it in a new one.
        -- Not neo-tree's own `open_tab_drop`: it replaces the current file instead of opening a tab.
        ['t'] = function(state)
          state.commands.revert_preview()
          local node = state.tree:get_node()
          local win = node.type == 'file' and vim.fn.win_findbuf(vim.fn.bufadd(node.path))[1]
          if win then
            vim.api.nvim_set_current_win(win)
          else
            state.commands.open_tabnew(state)
          end
        end,
      },
    },
    filtered_items = {
      visible = true,
      hide_dotfiles = false,
      hide_gitignored = true, -- You can adjust this as needed
    },
  },
  event_handlers = {
    -- {
    --   event = 'file_open_requested',
    --   handler = function()
    --     -- auto close
    --     require('neo-tree.command').execute { action = 'close' }
    --   end,
    -- },
  },
  -- Other Neo-tree configuration options...
}
vim.api.nvim_create_autocmd('VimEnter', {
  callback = vim.schedule_wrap(function()
    local bufname = vim.api.nvim_buf_get_name(0)
    local cwd = vim.fn.getcwd()
    if bufname == '' or vim.startswith(bufname, cwd) then
      vim.cmd 'Neotree show'
    end
  end),
})
vim.api.nvim_create_autocmd('BufEnter', {
  nested = true,
  -- Scheduled: neo-tree lists a file only after switching to it, so checking right away would quit on open.
  callback = vim.schedule_wrap(function()
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_config(win).relative == '' then
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].buflisted and vim.bo[buf].filetype ~= 'neo-tree' then
          return
        end
      end
    end
    vim.cmd 'qa'
  end),
})
