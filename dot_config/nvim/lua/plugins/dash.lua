return {
  "mrjones2014/dash.nvim",
  run = "make install", -- if needed for specific binaries
  config = function()
    -- Optional keymap example
    vim.keymap.set("n", "<leader>d", ":Dash<CR>", { silent = true, desc = "Search Dash docs" })
  end,
  keys = {
    { "<localleader>d", "<cmd>DashWord<cr>", desc = "Dash: lookup word" },
    { "<localleader>s", "<cmd>Dash<cr>", desc = "Dash" },
  },
}
