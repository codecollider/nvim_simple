-- Python indentation
vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.softtabstop = 4
vim.opt_local.expandtab = true

-- F5: Save and execute Python script
vim.keymap.set("n", "<F5>", function()
    vim.cmd("write")
    local python = vim.fn.expand("~/python/pippi/bin/python")
    local file = vim.fn.expand("%:p")
    vim.cmd("!" .. vim.fn.shellescape(python)
        .. " " .. vim.fn.shellescape(file))
end, { buffer = true, desc = "Run Python script" })
