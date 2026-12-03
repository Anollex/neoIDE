return {
    'folke/snacks.nvim',
    lazy = false,
    priority = 1000,
    opts = {
        picker = { enabled = true },
    },
    keys = {
        { '<leader>ff', function() Snacks.picker.files() end, desc = 'Find files' },
        { '<leader>sg', function() Snacks.picker.grep() end,  desc = 'Grep' },
    },
}
