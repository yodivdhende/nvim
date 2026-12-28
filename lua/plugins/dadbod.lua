return {
  {
    "ellisonleao/dotenv.nvim",
    lazy = false,
    priority = 900,
    opts = { enable_on_load = true, verbose = false },
  },
  {
    "tpope/vim-dadbod",
    lazy = true,
  },
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      "tpope/vim-dadbod",
      { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
    keys = {
      { "<leader>D", "<cmd>DBUIToggle<cr>", desc = "Toggle DB UI" },
    },
    config = function()
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"

      local dbs = {}

      if vim.env.DATABASE_URL then
        table.insert(dbs, { name = "database", url = vim.env.DATABASE_URL })
      end

      if vim.env.RAILWAY_MYSQL_URL then
        table.insert(dbs, { name = "railway", url = vim.env.RAILWAY_MYSQL_URL })
      end

      -- Project-local connections: `.dadbod.json` in the cwd, a JSON list of { name, url }
      local local_file = vim.fn.getcwd() .. "/.dadbod.json"
      if vim.fn.filereadable(local_file) == 1 then
        local ok, decoded = pcall(vim.json.decode, table.concat(vim.fn.readfile(local_file), "\n"))
        if ok and type(decoded) == "table" then
          for _, db in ipairs(decoded) do
            if db.name and db.url then
              table.insert(dbs, 1, { name = db.name, url = db.url })
            end
          end
        else
          vim.notify("Invalid .dadbod.json", vim.log.levels.WARN)
        end
      end

      if #dbs > 0 then
        vim.g.dbs = dbs
      end
    end,
  },
  -- Wire dadbod completion into nvim-cmp
  {
    "hrsh7th/nvim-cmp",
    optional = true,
    opts = function(_, opts)
      opts.sources = opts.sources or {}
      table.insert(opts.sources, { name = "vim-dadbod-completion" })
    end,
  },
}
