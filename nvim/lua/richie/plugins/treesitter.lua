return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        -- Install parsers
        require('nvim-treesitter').install({ "javascript", "lua", "vim", "vimdoc", "query", "scala" })
        
        -- Enable treesitter highlighting for specified filetypes
        vim.api.nvim_create_autocmd('FileType', {
            pattern = { 'javascript', 'lua', 'vim', 'vimdoc', 'query', 'scala' },
            callback = function()
                vim.treesitter.start()
            end,
        })
    end,
}
