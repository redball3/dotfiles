return {
    "scalameta/nvim-metals",
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    ft = { "scala", "sbt", "java" },
    config = function()
        local metals = require("metals")
        local metals_config = metals.bare_config()

        metals_config.settings = {
            enableSemanticHighlighting = true,
            showImplicitArguments = true,
            showInferredType = true,
            superMethodLensesEnabled = true,
            showImplicitConversionsAndClasses = true,
        }
        metals_config.init_options.statusBarProvider = "on"

        metals_config.on_attach = function(client, bufnr)
            local opts = { buffer = bufnr, remap = false }

            local signature_setup = {
                bind = true,
                handler_opts = {
                    border = "rounded"
                }
            }
            require("lsp_signature").on_attach(signature_setup, bufnr)
            vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
            vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
            vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, opts)
            vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
            vim.keymap.set("n", "[d", function() vim.diagnostic.goto_next() end, opts)
            vim.keymap.set("n", "]d", function() vim.diagnostic.goto_prev() end, opts)
            vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end, opts)
            vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end, opts)
            vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, opts)
            vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
            vim.keymap.set("v", "<C-K>", function() vim.lsp.buf.hover() end, opts)
            vim.keymap.set("n", "<leader>oo", function() require("telescope").extensions.metals.commands() end, opts)
        end

        local nvim_metals_group = vim.api.nvim_create_augroup("nvim-metals", { clear = true })
        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "scala", "sbt", "java" },
            callback = function()
                require("metals").initialize_or_attach(metals_config)
            end,
            group = nvim_metals_group,
        })
    end,
}
