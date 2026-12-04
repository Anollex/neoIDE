return {
    'olimorris/codecompanion.nvim',
    version = '^19.0.0',
    dependencies = { 'nvim-lua/plenary.nvim', },
    cmd = { 'CodeCompanion', 'CodeCompanionChat', 'CodeCompanionActions' },
    opts = {
        interactions = {
            chat = { adapter = 'claude_code' },
        },
    },
    keys = {
        { '<leader>aa', '<cmd>CodeCompanionChat Toggle<CR>', desc = 'Toggle chat mode' },
        { '<leader>as', '<cmd>CodeCompanionChat Add<CR>',    desc = 'Add selected text to chat' },
    },
}
