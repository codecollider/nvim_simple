return {
  {
    "miikanissi/modus-themes.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.opt.termguicolors = true

      require("modus-themes").setup({
        style = "modus_operandi", -- light
        -- style = "modus_vivendi", -- dark
      })

      vim.cmd.colorscheme("modus")
    end,
  },
}
