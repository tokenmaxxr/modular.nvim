local function gh(repo)
  return 'https://github.com/' .. repo
end

-- [[ Java ]]
vim.pack.add {
  -- Pinned to the commit that nvim-java asks for in its README
  { src = gh 'JavaHello/spring-boot.nvim', version = '218c0c26c14d99feca778e4d13f5ec3e8b1b60f0' },
  gh 'MunifTanjim/nui.nvim',
  gh 'mfussenegger/nvim-dap',
}

-- nvim-java slows down every startup, and its first `setup()` blocks while it downloads
--  jdtls, a JDK and more (about 700 MB on disk). So only install it here (the empty `load`
--  function skips loading it), and load it when the first Java file is opened.
vim.pack.add({ gh 'nvim-java/nvim-java' }, { load = function() end })
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Set up nvim-java when the first Java file is opened',
  group = vim.api.nvim_create_augroup('custom-nvim-java', { clear = true }),
  pattern = 'java',
  callback = function()
    vim.cmd.packadd 'nvim-java'
    local ok, err = pcall(require('java').setup, {
      -- Your nvim-java configuration goes here
    })
    if not ok then
      vim.notify('nvim-java setup failed, reopen the file to retry: ' .. err, vim.log.levels.ERROR)
      return
    end

    -- Your jdtls configuration goes here
    -- vim.lsp.config('jdtls', {
    --   settings = {
    --     java = {
    --       configuration = {
    --         runtimes = {
    --           { name = 'JavaSE-23', path = '/usr/local/sdkman/candidates/java/23-tem' },
    --         },
    --       },
    --     },
    --   },
    -- })
    vim.lsp.enable 'jdtls' -- Also attaches to the buffer that triggered this

    -- The Spring Boot server starts from a FileType autocommand that `setup()` has only
    --  just created, so run it for the buffer that triggered this
    if vim.fn.exists '#spring_boot_ls#FileType' == 1 then
      vim.cmd.doautoall 'spring_boot_ls FileType'
    end

    return true -- Set up, so remove this autocommand
  end,
})

-- vim: ts=2 sts=2 sw=2 et
