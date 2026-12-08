-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.autoformat = false

-- Local leader = comma. Set before lazy.nvim loads so <localleader> maps (e.g. molten) bind correctly.
-- Note: this shadows the built-in `,` (reverse f/F/t/T repeat) and bare `,` waits `timeoutlen` ms.
vim.g.maplocalleader = ","
vim.filetype.add({
  extension = {
    metal = "metal",
  },
})

vim.g.neovide_cursor_vfx_mode = "railgun"
vim.o.guifont = "FiraCode Nerd Font:h18:#h-slight"

-- Python host for remote plugins (molten-nvim). Dedicated venv with pynvim + jupyter_client,
-- kept separate from any project venv. Jupyter kernels (e.g. the `arena` kernel) run separately.
vim.g.python3_host_prog = vim.fn.expand("~/.venvs/neovim/bin/python")


