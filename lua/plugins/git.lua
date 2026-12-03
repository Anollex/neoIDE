return {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {},
    keys = {
        { ']h',         '<cmd> Gitsigns nav_hunk next <CR>', desc = 'Next hunk' },
        { '[h',         '<cmd>Gitsigns nav_hunk prev<CR>',   desc = 'Prev hunk' },
        { '<leader>gp', '<cmd>Gitsigns preview_hunk<CR>',    desc = 'Hunk preview' },
        { '<leader>gb', '<cmd>Gitsigns blame_line<CR>',      desc = 'Show blame' },
        { '<leader>gr', '<cmd>Gitsigns reset_hunk<CR>',      desc = 'Reset hunk' },
    },
}
