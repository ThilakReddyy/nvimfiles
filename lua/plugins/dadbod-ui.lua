return {
  "kristijanhusak/vim-dadbod-ui",
  dependencies = {
    { "tpope/vim-dadbod", lazy = true },

    { "hrsh7th/nvim-cmp", lazy = true },
    {
      "kristijanhusak/vim-dadbod-completion",
      ft = { "sql", "mysql", "plsql" },
      lazy = true,
    }, -- Optional
  },
  cmd = {
    "DBUI",
    "DBUIToggle",
    "DBUIAddConnection",
    "DBUIFindBuffer",
  },
  config = function()
    vim.g.dbs = {
      { name = "SDR-LOCAL", url = "postgresql://thilakreddy:1234@localhost:5432/sdr" },
      { name = "erp-LOCAL", url = "postgresql://thilakreddy:1234@localhost:5432/erp" },
      { name = "JOBS-LOCAL", url = "postgresql://thilakreddy:1234@localhost:5432/mydatabase" },
      {
        name = "JOBS-RAILWAY",
        url = "postgresql://postgres:NpSLATnATRyPOElXLalicqFRhIOXeMKO@autorack.proxy.rlwy.net:22269/railway",
      },
    }
    require("cmp").setup({
      sources = {
        { name = "vim-dadbod-completion" },
      },
    })
  end,
  init = function()
    -- Your DBUI configuration
    vim.g.db_ui_use_nerd_fonts = 1
  end,
}
