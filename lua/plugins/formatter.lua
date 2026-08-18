return {
    'stevearc/conform.nvim',
    opts = {},
    config = function ()
        local conform = require('conform')
        conform.setup({
            formatters_by_ft = {
                lua = { "stylua", lsp_format = "fallback" },
                php = { "php_cs_fixer", "phpcbf" },
                rust = { "rustfmt", lsp_format = "fallback" },
                twig = { "twig-cs-fixer" },
                yaml = { "prettier" },
            },
        })
    end,
}
