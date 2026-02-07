return {
    "nvim-neotest/neotest",
    dependencies = {
        "nvim-neotest/nvim-nio",
        "nvim-lua/plenary.nvim",
        "antoinemadec/FixCursorHold.nvim",
        "nvim-neotest/neotest-go",
        "rouge8/neotest-rust",
    },
    config = function()
        local neotest_ns = vim.api.nvim_create_namespace("neotest")
        vim.diagnostic.config({
            virtual_text = {
                format = function(diagnostic)
                    local message = diagnostic.message:gsub("\n", " "):gsub("\t", " "):gsub("%s+", " "):gsub("^%s+", "")
                    return message
                end,
            },
        }, neotest_ns)

        local neotest = require("neotest")
        local gotest = require("neotest-go")
        local rusttest = require("neotest-rust")

        neotest.setup({
            adapters = {
                gotest,
                rusttest,
            },
            status = { virtual_text = true },
            output = { open_on_run = true },
            diagnostic = {
                enabled = true
            }
        })

        local root_patterns = { "go.mod", "Cargo.toml" }
        local root_dir = vim.fs.dirname(vim.fs.find(root_patterns, { upward = true })[1])

        local runallTests = function()
            neotest.run.run(root_dir)
        end

        vim.keymap.set("n", "<leader>t", runallTests, {})
        vim.keymap.set("n", "<leader>to", function() neotest.summary.toggle() end, {})
        vim.keymap.set("n", "<leader>tw", function() neotest.watch.toggle(root_dir) end, {})
    end,
}
