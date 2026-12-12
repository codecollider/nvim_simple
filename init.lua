require("config.globals")
require("config.lazy")

vim.o.background = "light"
vim.cmd.colorscheme("modus_operandi")

vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50"
vim.opt.laststatus = 2

vim.api.nvim_create_autocmd("FileType", {
  pattern = "supercollider",
  callback = function()
    vim.opt_local.statusline =
      "%f %m %=%{v:lua.require'scnvim.statusline'.get_server_status()} %l:%c"
  end,
})
