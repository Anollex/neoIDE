vim.api.nvim_create_autocmd( 'FileType', {
    callback = function(args)
        local servers = require('mason-lspconfig').get_available_servers({ filetype = args.match })
        if #servers == 0 then return end

        local pkg = require('mason-registry').get_package
        local map = require('mason-lspconfig').get_mappings()
        local mason_names = {}
        for _, server in ipairs(servers) do
            local pkg_name = map.lspconfig_to_package[server]
            table.insert(mason_names, pkg_name)
            if pkg(pkg_name):is_installed() or pkg(pkg_name):is_installing() then return end
        end

        local function install_message(name)
            vim.notify('Installing ' .. name)
            pkg(name):install({}, function(status, result)
                vim.schedule(function()
                    if status then
                        vim.notify('Install ' .. name .. ' finish')
                    else
                        vim.notify('Failed: ' .. tostring(result), vim.log.levels.ERROR)
                    end
                end)
            end)
        end

        if #mason_names == 1 then
            install_message(mason_names[1])
            return
        end

        vim.ui.select(mason_names, { prompt = 'Choose' }, function(choice)
            if choice == nil then return end

            install_message(choice)
        end)
    end,
})
