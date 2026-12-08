-- lldb-dap ships with Xcode but isn't on PATH; resolve it via xcrun.
-- Debug configs come from each project's .vscode/launch.json.
return {
  "mfussenegger/nvim-dap",
  opts = function()
    require("dap").adapters["lldb-dap"] = {
      type = "executable",
      command = vim.trim(vim.fn.system("xcrun -f lldb-dap")),
      name = "lldb-dap",
    }
  end,
}
