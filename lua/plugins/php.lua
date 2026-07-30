return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        intelephense = {
          -- Disable auto formatting for PHP files (as `controllers.php` files are
          -- typically large and do not require auto formatting) after every save.
          -- NOTE: It isn't working for some reason. Temporary fix: `:lua vim.b.autoformat = false`
          -- on_attach = function(client)
          --   client.server_capabilities.documentFormattingProvider = false
          --   client.server_capabilities.documentRangeFormattingProvider = false
          -- end,
        },
      },
    },
  },
}
