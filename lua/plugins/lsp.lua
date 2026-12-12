return {
    "neovim/nvim-lspconfig",
    config = function()
        local venv = vim.fn.expand("~/python/pippi")

        vim.lsp.config("basedpyright", {
            cmd = {
                venv .. "/bin/basedpyright-langserver",
                "--stdio",
            },
            settings = {
                python = {
                    pythonPath = venv .. "/bin/python",
                },
                basedpyright = {
                    analysis = {
                        typeCheckingMode = "basic",
                    },
                },
            },
        })

        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(ev)
                local client =
                    vim.lsp.get_client_by_id(ev.data.client_id)

                if client and client.name == "basedpyright" then
                    vim.lsp.completion.enable(
                        true, client.id, ev.buf,
                        { autotrigger = true }
                    )
                end
            end,
        })

        vim.lsp.enable("basedpyright")
    end,
}
