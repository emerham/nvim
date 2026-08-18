--
local lua_line_theme
--- Setup colors
-- @param color the color name
function ColorMyPencils(color)
    color = color or "rose-pine-moon"
    vim.cmd.colorscheme(color)

    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

return {
    {
        "Mofiqul/dracula.nvim",
        config = function()
            require('dracula').setup({
                --ColorMyPencils('dracula')
            })
        end,
        opts = {}
    },
    {
        "gruvbox-community/gruvbox",
        name = "gruvbox",
        init = function()
            vim.g.gruvbox_italic = 1
        end,
        priority = 1000,
    },
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000
    },
    {
        "rebelot/kanagawa.nvim",
        name = "kanagawa",
        lazy = false,
        priority = 1000,
        config = function()
            require('kanagawa').setup({
                ColorMyPencils('kanagawa'),
            })
        end,
    },
    {
        'nvim-lualine/lualine.nvim',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            'arkav/lualine-lsp-progress' },
        opts = {
            options = {
                theme = lua_line_theme,
                refresh = {},
            },
        },
        config = function ()
            require('lualine').setup {
                sections = {
                   lualine_c = {
                        'filename',
                        'lsp_progress'
                    },
                },
            }
        end,
    },
}
