return {

  "nickjvandyke/opencode.nvim",

  keys = {
    {
      "<leader>cia",
      function() require("opencode").ask("@this: ") end,
      desc = "Ask OpenCode…",
      mode = { "n", "x" }
    },
    {
      "<leader>cis",
      function() require("opencode").select() end,
      desc = "Select OpenCode…",
      mode = { "n", "x" }
    },
    {
      "<leader>cir",
      function() return require("opencode").operator("@this") end
      ,
      desc = "Send range to OpenCode",
      expr = true,
      mode = { "n", "x" }
    },
    {
      "<leader>cii",
      function() return require("opencode").operator("@this") .. "_" end,
      desc = "Send line to OpenCode",
      expr = true
    }
  },
  config = function()
    ---@type opencode.Opts
    vim.g.opencode_opts = {

      -- Your configuration, if any; goto definition on the type for details
      server = { url = "http://127.0.0.1:50938", password = "local", start = false }
    }
  end
}
