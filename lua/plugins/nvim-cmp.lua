return {
    {
        "hrsh7th/nvim-cmp",

        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            local cmp = require("cmp")
            vim.opt.pumheight = 10
            vim.opt.pumwidth = 18

            cmp.setup({
                window = {
                    completion = {
                        border = "rounded",
                        winhighlight = "Normal:Normal,FloatBorder:FloatBorder,CursorLine:PmenuSel,Search:None",
                    },
                    documentation = {
                        border = "rounded",
                        winhighlight = "Normal:Normal,FloatBorder:FloatBorder,Search:None",
                    },
                },
                snippet = {
                    expand = function(args)
                        require("luasnip").lsp_expand(args.body)
                    end,
                },

                -- ✅ 默认选中第一项（像 VSCode/WebStorm）
                preselect = cmp.PreselectMode.Item,
                completion = {

                    completeopt = "menu,menuone,noinsert",
                },

                formatting = {
                    fields = { "abbr", "kind" },
                    format = function(_, vim_item)
                        local max_width = 36
                        if #vim_item.abbr > max_width then
                            vim_item.abbr = vim_item.abbr:sub(1, max_width - 3) .. "..."
                        end
                        return vim_item
                    end,
                },

                mapping = cmp.mapping.preset.insert({
                    -- 用上下键选择
                    ["<Down>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
                    ["<Up>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),

                    -- 回车确认（不动光标也会确认第一项）
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),

                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                }),

                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "vsnip" },
                    { name = "path" },
                    --{ name = "buffer" },
                }),
            })

            -- 可选：命令行补全
            cmp.setup.cmdline(":", {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
            })
        end,
    },
}
