-- Load plugin modules in order.
local load = require('pack').load

-- The colorscheme goes first: gitsigns derives its staged sign colors from the active one.
load 'kickstart.plugins.tokyonight'
load 'kickstart.plugins.guess-indent'
load 'kickstart.plugins.gitsigns'
load 'kickstart.plugins.which-key'
load 'kickstart.plugins.todo-comments'
load 'kickstart.plugins.mini'
load 'kickstart.plugins.telescope'
load 'kickstart.plugins.lspconfig'
load 'kickstart.plugins.conform'
load 'kickstart.plugins.blink-cmp'
load 'kickstart.plugins.treesitter'

-- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
-- init.lua. If you want these files, they are in the repository, so you can just download them and
-- place them in the correct locations.

-- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
--
--  Here are some example plugins that I've included in the Kickstart repository.
--  Uncomment any of the lines below to enable them (you will need to restart nvim).
--
-- load 'kickstart.plugins.debug'
load 'kickstart.plugins.indent_line'
-- load 'kickstart.plugins.lint'
load 'kickstart.plugins.autopairs'
load 'kickstart.plugins.neo-tree'

-- NOTE: You can add your own plugins, configuration, etc. in `lua/custom/plugins/*.lua`.
--
-- `custom.plugins` automatically loads files from that directory, but their
-- order is unspecified. If plugins depend on each other, keep them in the same
-- file and put their `vim.pack.add()` and `setup()` calls in the required order.
--
-- If separate modules need a specific order, require them explicitly instead:
-- load 'custom.plugins.colorscheme'
-- load 'custom.plugins.ui'
-- load 'custom.plugins.git'
load 'custom.plugins'

-- vim: ts=2 sts=2 sw=2 et
