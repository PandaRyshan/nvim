-- 使用 lazy.nvim 作为插件管理器
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- 插件列表
require("lazy").setup({
    -- 主题
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = true,
        priority = 1000
    },
    {
        "projekt0n/github-nvim-theme",
        name = "github-theme",
        lazy = true,        -- 主题必须在启动时加载
        priority = 1000,     -- 优先级高，确保先加载
        config = function()
            -- 配置选项（可选）
            require("github-theme").setup({
                options = {
                    transparent = false,        -- 透明背景
                    hide_end_of_buffer = true,  -- 隐藏缓冲区末尾的 ~
                    dark_sidebar = true,        -- 侧边栏用深色背景
                    dark_float = false,         -- 浮动窗口用深色
                    dim_inactive = false,       -- 非活动窗口变暗
                    styles = {
                        comments = "italic",
                        functions = "NONE",
                        keywords = "italic",
                        variables = "NONE",
                    },
                },
            })

            -- 设置你喜欢的主题风格
            -- vim.cmd("colorscheme github_dark")
            -- vim.cmd("colorscheme github_dark_dimmed") -- 低对比
            vim.cmd("colorscheme github_dark_high_contrast") -- 高对比
            -- vim.cmd("colorscheme github_light_default") -- 白色
        end,
    },
    {
        "dasupradyumna/midnight.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("midnight")
        end,
    },
    {
        "yonatan-perel/lake-dweller.nvim",
        lazy = true,
        priority = 1000,
        config = function()
            require("lake-dweller").setup({
                transparent = false,
                italics = true,
            })
            vim.cmd.colorscheme("lake-dweller")
        end,
    },
    {
        "romanaverin/charleston.nvim",
        lazy = true,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("charleston")
        end,
    },
    -- 深炭黑色主题
    {
        "bluz71/vim-nightfly-colors",
        name = "nightfly",
        lazy = true,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("nightfly")
        end,
    },

    -- 或者：深色午夜主题
    {
        "bluz71/vim-moonfly-colors",
        name = "moonfly",
        lazy = true,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("moonfly")
        end,
    },

    -- 核心插件
    { "nvim-lua/plenary.nvim", lazy = true },
    { "folke/which-key.nvim", config = true },
    { "windwp/nvim-autopairs", config = true },
    { "numToStr/Comment.nvim", config = true },

    -- 文件树
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        cmd = "Neotree",
        keys = {
            { "<leader>e", ":Neotree toggle<CR>", desc = "Toggle file tree" },
        },
        opts = {
            close_if_last_window = true,
            window = {
                position = "left",
                width = 30,
            },
            filesystem = {
                filtered_items = {
                    visible = true,
                    hide_dotfiles = false,
                    hide_gitignored = false,
                },
                follow_current_file = true,
            },
        },
    },

    -- 模糊搜索
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",
        dependencies = { "nvim-lua/plenary.nvim" },
        cmd = "Telescope",
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
            { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
            { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Buffers" },
            { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Help tags" },
            { "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
        },
    },

    -- 语法高亮增强 (使用新版本API)
    {
        "nvim-treesitter/nvim-treesitter",
        version = false, -- 拉取最新版本，不使用 tag
        build = ":TSUpdate",
        -- 重点：新的配置方式，直接调用 setup 并传入配置表
        config = function()
            -- highlight 和 indent 等模块直接在 setup 中定义
            require("nvim-treesitter").setup({
                -- 你希望 treesitter 确保安装的解析器列表
                ensure_installed = {
                    "lua", "vim", "vimdoc",
                    "bash", "python", "go",
                    "yaml", "json", "toml",
                    "dockerfile", "hcl", "terraform",
                    "regex", "markdown", "rust",
                },
                auto_install = true, -- 自动安装缺失的解析器
                highlight = {
                    enable = true,   -- 启用高亮
                    additional_vim_regex_highlighting = false,
                },
                indent = { enable = true }, -- 启用基于语法树的缩进
            })
        end,
        -- 其他选项如 main, build 等保持不变
        main = "nvim-treesitter",
        -- ... 你的其他配置 ...
    },

    -- LSP 相关
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        config = function()
            require("plugins.configs.mason-lspconfig")
        end,
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            require("plugins.configs.lsp")
        end,
    },

    -- 自动补全
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")
            
            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                }, {
                    { name = "buffer" },
                    { name = "path" },
                }),
            })
        end,
    },

    -- 悬浮终端
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        config = function()
            require("toggleterm").setup({
                size = 20,
                open_mapping = [[<leader>t]],
                direction = "float",
                float_opts = {
                    border = "curved",
                },
            })
            
            -- 终端快捷键
            function _G.set_terminal_keymaps()
                local opts = { buffer = 0 }
                vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], opts)
                vim.keymap.set('t', 'jk', [[<C-\><C-n>]], opts)
            end
            vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')
        end,
    },

    -- Git 增强
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup()
        end,
    },

    -- 状态栏
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            -- 自动检测当前主题
            local function get_lualine_theme()
                local colorscheme = vim.g.colors_name or "auto"

                -- 根据不同的 colorscheme 返回对应的 lualine 主题
                local theme_map = {
                    theme = "auto",
                    --theme = "catppuccin",
                    component_separators = { left = "", right = "" },
                    section_separators = { left = "", right = "" },
                }

                return theme_map[colorscheme] or "auto"
            end

            require("lualine").setup({
                options = {
                    theme = get_lualine_theme(),  -- 动态获取主题
                    component_separators = { left = "", right = "" },
                    section_separators = { left = "", right = "" },
                },
            })
        end,
    },

    -- 语言增强插件（都放在这里，避免重复 import）
    -- Markdown
    {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = {},
        ft = { "markdown" },
    },
    
    -- YAML 增强
    {
        "cwrau/yaml-schema-detect.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        ft = { "yaml", "yml" },
        opts = {},
    },
    
    -- Python 增强
    {
        "linux-cultist/venv-selector.nvim",
        dependencies = { "nvim-telescope/telescope.nvim" },
        ft = { "python" },
        keys = {
            { "<leader>pv", ":VenvSelect<CR>", desc = "选择 Python 虚拟环境" },
        },
    },
    
    -- Rust 增强
    {
        "simrat39/rust-tools.nvim",
        ft = { "rust" },
        dependencies = { "neovim/nvim-lspconfig" },
        config = function()
            local rt = require("rust-tools")
            rt.setup({
                server = {
                    on_attach = function(_, bufnr)
                        vim.keymap.set("n", "<leader>rr", rt.runnables.runnables, { buffer = bufnr, desc = "运行" })
                    end,
                },
            })
        end,
    },
    
    -- TOML
    {
        "cespare/vim-toml",
        ft = { "toml", "Cargo.lock" },
    },
    
    -- Bash 增强（使用更现代的工具）
    {
        "nvim-treesitter/nvim-treesitter",
        -- 这个我们已经有了，只需确保 bash 在 ensure_installed 里
    },

    -- Shell 语法检查
    {
        "koalaman/shellcheck",
        build = "brew install shellcheck",  -- 如果是 macOS
        -- Ubuntu: sudo apt install shellcheck
        -- 或者通过 Mason 安装
    },

    -- 或者使用这个专门为 Neovim 设计的 Shell 插件
    {
        "projekt0n/github-nvim-theme",  -- 这不是必需的，只是一个例子
        -- 实际上，对于 Shell 脚本，Treesitter + LSP 已经足够
    },

    -- 自动注释
    {
        "numToStr/Comment.nvim",
        lazy = false,  -- 或者使用 event = "VeryLazy"
        config = function()
            require("Comment").setup({
                -- 添加自定义配置（可选）
                padding = true,      -- 注释符号后自动加空格
                sticky = true,       -- 注释时保持缩进
                ignore = nil,        -- 忽略某些文件类型
                toggler = {
                    line = "gcc",    -- 行注释切换
                    block = "gbc",   -- 块注释切换
                },
                opleader = {
                    line = "gc",     -- 配合 motion 的行注释
                    block = "gb",    -- 配合 motion 的块注释
                },
                extra = {
                    above = "gcO",   -- 在当前行上方添加注释
                    below = "gco",   -- 在当前行下方添加注释
                    eol = "gcA",     -- 在行尾添加注释
                },
            })
        end,
    },

    -- 自动格式化py文件
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    python = { "ruff_format" },  -- 用 Ruff 格式化
                },
                format_on_save = {
                    timeout_ms = 500,
                    lsp_fallback = true,
                },
            })
        end,
    },
})
