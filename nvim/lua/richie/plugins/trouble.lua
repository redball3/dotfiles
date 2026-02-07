return {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        auto_close = false,
        auto_open = false,
        auto_preview = true,
        multiline = true,
        indent_guides = true,
    },
    config = function(_, opts)
        local trouble = require("trouble")
        trouble.setup(opts)

        vim.keymap.set("n", "<leader>xx", function() trouble.toggle() end)
        vim.keymap.set("n", "<leader>vd", function() trouble.toggle("diagnostics") end)
        vim.keymap.set("n", "<leader>dd", function() trouble.toggle("diagnostics_buffer") end)
        vim.keymap.set("n", "<leader>qf", function() trouble.toggle("quickfix") end)
        vim.keymap.set("n", "<leader>xl", function() trouble.toggle("loclist") end)
        vim.keymap.set("n", "gR", function() trouble.toggle("lsp_references") end)
    end,
}
