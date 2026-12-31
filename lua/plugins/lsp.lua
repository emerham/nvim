local utils = require("config.utils")
return {
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            ensure_installed = {
                "bashls",
                "cssls",
                "eslint",
                "html",
                "intelephense",
                "lua_ls",
                "rust_analyzer",
                "texlab",
                "ts_ls",
                "twiggy_language_server",
                "yamlls",
                "sqls"
            },
        },
        dependencies = {
            { "mason-org/mason.nvim", opts = {
                ui = {
                    icons = {
                        package_installed = "✓",
                        package_pending = "→",
                        package_uninstalled = "✗",
                    }
                }
            } },
            "neovim/nvim-lspconfig",
        },
        config = function(_, opts)
            -- require("mason").setup()
            require("mason-lspconfig").setup(opts)
            vim.lsp.config("*", {
                -- on_attach = function(client, bufnr) ... end,
            })
            vim.lsp.inlay_hint.enable(true)
            vim.lsp.config("intelephense", {
                cmd = { "intelephense", "--stdio" },
                filetypes = { "php" },
                init_options = { licenceKey = utils.get_intelephense_license_key() },
                root_markers = { ".git", {"composer.lock", "composer.json"} },
                settings = {
                    intelephense = {
                        files = { maxSize = 5000000 },
                    }
                },
            })
            vim.lsp.config("twiggy_language_server", {
                filetypes = { "twig", "html.twig", "xml.twig" },
            })
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" }
                        },
                    },
                },
            })
            vim.lsp.config("rust_analyzer", {
                settings = {
                    ["rust-analyzer"] = {
                        check = { command = "clippy" }
                    }
                }
            })
            vim.lsp.config("texlab", {
                settings = {
                    texlab = {
                        latexFormatter = "latexindent",
                        latexindent = {
                            modifyLineBreaks = true
                        }
                    }
                }
            })
            vim.lsp.config("yamlls", {
                settings = {
                    yaml = {
                        validate = true,
                        schemas = {
                            ["https://www.schemastore.org/drupal-recipe.json"] = {
                                "**/recipes/**/*.yml",
                                "**/recipe.yml",
                                "drupal-recipe.yml"
                            },
                        },
                        schemaStore = {
                            enable = true,
                        },
                    },
                },
            })
            vim.lsp.enable({
                "bashls",
                "cssls",
                "eslint",
                "html",
                "intelephense",
                "lua_ls",
                "rust_analyzer",
                "sqls",
                "texlab",
                "ts_ls",
                "twiggy_language_server",
                "yamlls" })
            end,
        },
    }
