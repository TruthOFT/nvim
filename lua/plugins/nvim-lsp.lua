return {
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            { "williamboman/mason.nvim",        opts = {} },
            { "mason-org/mason-lspconfig.nvim", opts = {} },
        },

        init = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            local mason = vim.fn.stdpath("data")
            local vue_ts_plugin = vim.fs.joinpath(
                mason,
                "mason",
                "packages",
                "vue-language-server",
                "node_modules",
                "@vue",
                "typescript-plugin"
            )

            -- vtsls：TS 侧 + 注入 Vue TS plugin
            vim.lsp.config("vtsls", {
                capabilities = capabilities,
                filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
                settings = {
                    vtsls = {
                        tsserver = {
                            globalPlugins = {
                                {
                                    name = "@vue/typescript-plugin",
                                    location = vue_ts_plugin,
                                    languages = { "vue" },
                                    configNamespace = "typescript",
                                },
                            },
                        },
                    },
                },
            })
            vim.lsp.enable("vtsls")

            -- vue_ls：SFC/模板能力
            vim.lsp.config("vue_ls", { capabilities = capabilities })
            vim.lsp.enable("vue_ls")
            -- C/C++：Qt 项目使用 clangd
            vim.lsp.config("clangd", {
                capabilities = capabilities,
                cmd = {
                    "clangd",
                    "--background-index",
                    "--query-driver=g:/Qt/Tools/mingw1310_64/bin/g++.exe",
                },
                filetypes = { "c", "cpp", "objc", "objcpp" },
            })
            vim.lsp.enable("clangd")
        end,

        config = function()
            vim.diagnostic.config({

                underline = true,
                update_in_insert = true,
                virtual_text = { spacing = 4, source = "if_many", prefix = "●" },
                severity_sort = true,
                signs = true,
            })

            local border = "rounded"
            do
                local orig = vim.lsp.util.open_floating_preview
                ---@diagnostic disable-next-line: duplicate-set-field
                function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
                    opts = opts or {}
                    opts.border = opts.border or border
                    return orig(contents, syntax, opts, ...)
                end
            end


            vim.diagnostic.config({ float = { border = border } })
            -- 只注册一次 LspAttach：键位都在这里
            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local opts = { buffer = args.buf, silent = true }

                    -- 关闭底部列表窗口（如果有）
                    vim.keymap.set("n", "q", function()
                        pcall(vim.cmd, "lclose")
                        pcall(vim.cmd, "cclose")
                    end, { buffer = args.buf, silent = true, desc = "Close list window" })

                    -- 在当前 buffer 里优先用指定 client 发请求（避免多个 LSP 重复返回）
                    local function lsp_request_prefer(client_name, method, fallback)
                        local bufnr = args.buf
                        local clients = vim.lsp.get_clients({ bufnr = bufnr, name = client_name })
                        if #clients == 0 then
                            return fallback()
                        end

                        local client = clients[1]
                        local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
                        client.request(method, params, function(err, result, ctx, config)
                            local handler = vim.lsp.handlers[method]
                            if handler then
                                handler(err, result, ctx, config)
                            else
                                fallback()
                            end
                        end, bufnr)
                    end

                    local function prefer_vtsls(method, fallback)
                        if vim.bo[args.buf].filetype == "vue" then
                            return lsp_request_prefer("vtsls", method, fallback)
                        end
                        return fallback()
                    end

                    -- 跳转（vue 文件优先 vtsls，避免重复）
                    vim.keymap.set("n", "gd", function()
                        return prefer_vtsls("textDocument/definition", vim.lsp.buf.definition)
                    end, vim.tbl_extend("force", opts, { desc = "Go to Definition" }))

                    vim.keymap.set(
                        "n",
                        "gD",
                        vim.lsp.buf.declaration,
                        vim.tbl_extend("force", opts, { desc = "Go to Declaration" })
                    )

                    vim.keymap.set("n", "gi", function()
                        return prefer_vtsls("textDocument/implementation", vim.lsp.buf.implementation)
                    end, vim.tbl_extend("force", opts, { desc = "Go to Implementation" }))

                    vim.keymap.set("n", "gr", function()
                        return prefer_vtsls("textDocument/references", vim.lsp.buf.references)
                    end, vim.tbl_extend("force", opts, { desc = "References" }))

                    vim.keymap.set("n", "gy", function()
                        return prefer_vtsls("textDocument/typeDefinition", vim.lsp.buf.type_definition)
                    end, vim.tbl_extend("force", opts, { desc = "Type Definition" }))

                    -- 文档/签名
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover" }))
                    vim.keymap.set(
                        { "n", "i" },
                        "<C-k>",
                        vim.lsp.buf.signature_help,
                        vim.tbl_extend("force", opts, { desc = "Signature Help" })
                    )

                    -- 重构/动作
                    vim.keymap.set(
                        "n",
                        "<leader>rn",
                        vim.lsp.buf.rename,
                        vim.tbl_extend("force", opts, { desc = "Rename" })
                    )
                    vim.keymap.set(
                        { "n", "v" },
                        "<leader>ca",
                        vim.lsp.buf.code_action,
                        vim.tbl_extend("force", opts, { desc = "Code Action" })
                    )

                    -- 诊断
                    vim.keymap.set(
                        "n",
                        "gl",
                        vim.diagnostic.open_float,
                        vim.tbl_extend("force", opts, { desc = "Line Diagnostics" })
                    )
                    vim.keymap.set(
                        "n",
                        "[d",
                        vim.diagnostic.goto_prev,
                        vim.tbl_extend("force", opts, { desc = "Prev Diagnostic" })
                    )
                    vim.keymap.set(
                        "n",
                        "]d",
                        vim.diagnostic.goto_next,
                        vim.tbl_extend("force", opts, { desc = "Next Diagnostic" })
                    )
                end,
            })
        end,
    },
}
