return {
  { -- You can easily change to a different colorscheme.
    -- Change the name of the colorscheme plugin below, and then
    -- change the command in the config to whatever the name of that colorscheme is.
    --
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
    'folke/tokyonight.nvim',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('tokyonight').setup {
        -- transparent = true,
        styles = {
          -- sidebars = 'transparent',
          -- floats = 'transparent',
          comments = { italic = false }, -- Disable italics in comments
        },
      }

      -- Load the colorscheme here.
      -- Like many other themes, this one has different styles, and you could load
      -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
      vim.cmd.colorscheme 'tokyonight-night'

      -- Markdown in light mode, content only: windows showing a markdown buffer get
      -- gruvbox-material (soft, light) highlights through a window highlight
      -- namespace, while the file tree, floats and other windows stay night.
      -- Statusline and split separator groups are left out so those stay night in
      -- markdown windows too. The namespace is filled by loading the light scheme,
      -- copying its highlight groups, then restoring the current scheme; this runs
      -- on the first markdown window and again after any colorscheme change.
      local light_ns = vim.api.nvim_create_namespace 'markdown-light'
      local built, building = false, false
      local function build_light_ns()
        building = true
        local scheme, background = vim.g.colors_name, vim.o.background
        local ok, err = pcall(function()
          require('lazy').load { plugins = { 'gruvbox-material' } }
          vim.g.gruvbox_material_background = 'soft'
          vim.o.background = 'light'
          vim.cmd.colorscheme 'gruvbox-material'
          for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
            if not (name:match '^StatusLine' or name:match '^MiniStatusline' or name:match '^WinSeparator') then
              vim.api.nvim_set_hl(light_ns, name, hl)
            end
          end
        end)
        -- Always restore the editor's scheme, even if the light one failed to load.
        vim.o.background = background
        vim.cmd.colorscheme(scheme)
        -- Groups missing from the namespace fall back to the dark scheme's, e.g.
        -- tokyonight's dark box behind inline code (@markup.raw.markdown_inline).
        -- For treesitter groups only the dark scheme defines, use the nearest parent
        -- the light one has (@markup.raw, then @markup), like Neovim's own fallback.
        local light = vim.api.nvim_get_hl(light_ns, {})
        for name in pairs(vim.api.nvim_get_hl(0, {})) do
          if ok and not light[name] and name:sub(1, 1) == '@' then
            local parent = name:match '^(.+)%.[^.]+$'
            while parent and not light[parent] do
              parent = parent:match '^(.+)%.[^.]+$'
            end
            vim.api.nvim_set_hl(light_ns, name, parent and { link = parent } or {})
          end
        end
        built, building = true, false
        if not ok then
          vim.notify('markdown light mode: ' .. err, vim.log.levels.WARN)
        end
      end

      local function update(buf)
        local markdown = vim.bo[buf].filetype == 'markdown'
        if markdown and not built then
          build_light_ns()
        end
        local ns = markdown and light_ns or 0
        for _, win in ipairs(vim.fn.win_findbuf(buf)) do
          if vim.api.nvim_win_get_config(win).relative == '' then
            vim.api.nvim_win_set_hl_ns(win, ns)
          end
        end
      end
      local group = vim.api.nvim_create_augroup('markdown-light-mode', { clear = true })
      vim.api.nvim_create_autocmd({ 'BufWinEnter', 'FileType' }, {
        group = group,
        callback = function(args)
          update(args.buf)
        end,
      })
      vim.api.nvim_create_autocmd('ColorScheme', {
        group = group,
        callback = function()
          if not built or building then
            return
          end
          -- Rebuild now only if a window shows the light colors; otherwise the next
          -- markdown window does it. Deferred: a colorscheme loaded inside this
          -- autocmd doesn't fully apply.
          built = false
          for _, win in ipairs(vim.api.nvim_list_wins()) do
            if vim.api.nvim_get_hl_ns { winid = win } == light_ns then
              vim.schedule(build_light_ns)
              return
            end
          end
        end,
      })
    end,
  },
  -- Light scheme for markdown windows (see above); lazy.nvim loads it on first use.
  { 'sainnhe/gruvbox-material', lazy = true },
}
-- vim: ts=2 sts=2 sw=2 et
