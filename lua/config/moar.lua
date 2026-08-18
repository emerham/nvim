---
local augroup = vim.api.nvim_create_augroup
local MoarGroup = augroup('Moar', {})
local autocmd = vim.api.nvim_create_autocmd
autocmd('LspAttach', {
    group = MoarGroup,
    callback = function(e)
        local opts = { buffer = e.buf }
        local fzf = require("fzf-lua")

        vim.diagnostic.config({
            jump = { on_jump = function (diagnostic, bufnr)
                if not diagnostic then return end
                vim.diagnostic.open_float({bufnr = bufnr, focus = false, scope = "cursor"})
            end },
        })

        vim.keymap.set("n", "gd", fzf.lsp_definitions, opts)
        vim.keymap.set("n", "gi", fzf.lsp_implementations, opts)
        vim.keymap.set("n", "gr", fzf.lsp_references, opts)
        vim.keymap.set("n", "gt", fzf.lsp_typedefs, opts)
        vim.keymap.set("n", "rn", vim.lsp.buf.rename, opts)
        vim.keymap.set('n', 'K', function ()
            vim.lsp.buf.hover { max_height = 25, max_width = 100 }
        end, opts)

        -- Conform shortcut
        vim.keymap.set({ "n", "v" }, "<leader>f", function()
            require("conform").format({
                lsp_fallback = true,
                async = true,
                timeout_ms = 1000,
            })
        end, { buffer = e.buf, desc = "Conform formatter" })
    end
})
