-- Inline code execution + inline plots for regular .py files (no notebooks).
--   molten-nvim : sends lines/selections/cells to a Jupyter kernel, captures image/png
--   image.nvim  : draws those images over Neovim using rio's kitty graphics protocol
--
-- One-time setup that lives OUTSIDE this file:
--   * brew install imagemagick
--   * ~/.venvs/neovim  -> host venv with `pynvim` + `jupyter_client`
--     (pointed to by vim.g.python3_host_prog in lua/config/options.lua)
--   * `arena` Jupyter kernel registered from the project venv:
--       python -m ipykernel install --user --name arena --display-name "ARENA (uv)"
--
-- Usage: open a .py file -> `<localleader>mi` -> pick the `arena` kernel.
-- Then `<localleader>c` runs the current `# %%` cell; plots appear inline below it.

-- Evaluate the `# %%`-delimited cell under the cursor (Spyder/ipybridge style).
local function molten_eval_percent_cell()
  local start_line = vim.fn.search("^# %%", "bcnW") -- marker at/above cursor
  if start_line == 0 then
    start_line = 1
  end
  local next_marker = vim.fn.search("^# %%", "nW") -- next marker below
  local end_line = (next_marker == 0) and vim.fn.line("$") or (next_marker - 1)
  vim.fn.MoltenEvaluateRange(start_line, end_line)
end

return {
  {
    "3rd/image.nvim",
    build = false, -- using the magick CLI processor, so no luarock build is needed
    opts = {
      backend = "kitty", -- rio implements the kitty graphics protocol
      processor = "magick_cli", -- shells out to ImageMagick; avoids the hererocks/luarock dance
      integrations = {
        -- We only need image.nvim for molten output, not for rendering markdown/etc.
        markdown = { enabled = false },
        neorg = { enabled = false },
      },
      max_width_window_percentage = 80,
      max_height_window_percentage = 80,
      window_overlap_clear_enabled = true, -- hide images when a float/cmdline overlaps them
      editor_only_render_when_focused = true,
      tmux_show_only_in_active_window = true,
    },
  },
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    dependencies = { "3rd/image.nvim" },
    build = ":UpdateRemotePlugins",
    ft = { "python" }, -- lazy-load on Python files
    init = function()
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_auto_open_output = true -- pop the output (incl. plots) below the cell on eval
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_output = true -- also echo text output as virtual text under the cell
      vim.g.molten_virt_lines_off_by_1 = true
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_output_show_more = true
    end,
    keys = {
      { "<localleader>mi", "<cmd>MoltenInit<cr>", desc = "Molten: init / attach kernel" },
      { "<localleader>c", molten_eval_percent_cell, desc = "Molten: run # %% cell" },
      { "<localleader>l", "<cmd>MoltenEvaluateLine<cr>", desc = "Molten: run line" },
      { "<localleader>e", ":<C-u>MoltenEvaluateVisual<cr>gv", mode = "v", desc = "Molten: run selection" },
      { "<localleader>r", "<cmd>MoltenReevaluateCell<cr>", desc = "Molten: re-run cell" },
      { "<localleader>os", "<cmd>noautocmd MoltenEnterOutput<cr>", desc = "Molten: enter output window" },
      { "<localleader>oh", "<cmd>MoltenHideOutput<cr>", desc = "Molten: hide output" },
      { "<localleader>md", "<cmd>MoltenDelete<cr>", desc = "Molten: delete cell" },
    },
  },
}
