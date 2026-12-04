return {
    'stevearc/overseer.nvim',
    opts = {},
    cmd = { 'OverseerRun', 'OverseerShell', 'OverseerToggle' },
    keys = {
        { '<leader>mm', '<cmd>OverseerRun<CR>',    desc = 'Start task' },
        { '<leader>ms', '<cmd>OverseerShell<CR>',  desc = 'Run command as task' },
        { '<leader>mt', '<cmd>OverseerToggle<CR>', desc = 'Toggle task list' },
    },
}
