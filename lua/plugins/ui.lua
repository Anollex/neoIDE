return {
    {
        'nvim-lualine/lualine.nvim',
        event = 'VeryLazy',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            options = {
                theme = 'tokyonight',
                globalstatus = true,
            },
        },
    },
    {
        'folke/which-key.nvim',
        event = 'VeryLazy',
        opts = {
            spec = {
                { '<leader>f', group = 'Find' },
                { '<leader>s', group = 'Search' },
                { '<leader>c', group = 'Code' },
                { '<leader>g', group = 'Git' },
                { '<leader>m', group = 'Make' },
                { '<leader>a', group = 'AI' },
            },
        },
    },
}
