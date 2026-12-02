return {
    {
        'mason-org/mason-lspconfig.nvim',
        dependencies = {
            { 'mason-org/mason.nvim', opts = {} },
            'neovim/nvim-lspconfig',
        },
        opts = {

        },
    },
    {
        'folke/lazydev.nvim',
        ft = 'lua',
        opts = {},
    },
}
