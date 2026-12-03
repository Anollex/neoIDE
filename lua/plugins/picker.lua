return {
    'folke/snacks.nvim',
    lazy = false,
    priority = 1000,
    opts = {
        picker = { enabled = true },
        lazygit = {},
    },
    keys = {
        { '<leader>ff', function() Snacks.picker.files() end, desc = 'Find files' },
        { '<leader>sg', function() Snacks.picker.grep() end,  desc = 'Grep' },
        { '<leader>gg', function() Snacks.lazygit() end,      desc = 'Lazygit' },
    },
}
