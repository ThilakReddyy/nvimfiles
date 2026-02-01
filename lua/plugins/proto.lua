return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bufls = {
          cmd = { "bufls", "serve" },
          filetypes = { "proto" },
          root_dir = function(fname)
            local util = require("lspconfig.util")
            return util.root_pattern("buf.yaml", "buf.work.yaml", ".git")(fname)
          end,
        },
        clangd = {
          filetypes = { "c", "cpp", "objc", "objcpp" },
        },
      },
    },
  },
}
