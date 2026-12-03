return {
    'stevearc/conform.nvim',
    event = 'BufWritePre',
    cmd = 'ConformInfo',
    opts = {
        format_on_save = {
            timeout_ms = 500,
            lsp_format = 'fallback',
        },
        default_format_opts = {
            lsp_format = 'fallback',
        },
    },
    keys = {
        { '<leader>cf', function() require('conform').format({ async = true }) end, desc = 'Format' },
    },
}
