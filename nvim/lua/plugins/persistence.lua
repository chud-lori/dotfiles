return {
  "folke/persistence.nvim",
  event = "BufReadPre",
  opts = {
    options = { "buffers", "curdir", "tabpages", "winsize" },
  },
  keys = {
    { "<leader>qs", function() require("persistence").load() end, desc = "Restore session" },
    { "<leader>ql", function() require("persistence").load({ last = true }) end, desc = "Restore last session" },
    { "<leader>qd", function() require("persistence").stop() end, desc = "Stop session save" },
  },
  config = function(_, opts)
    require("persistence").setup(opts)
    -- Only save a session in project mode, so a bare file or plain nvim never overwrites one.
    if not vim.g.nvim_project_mode then
      require("persistence").stop()
    end
  end,
}
