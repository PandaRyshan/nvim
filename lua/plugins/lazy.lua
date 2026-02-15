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
    -- 主题（选择一个你喜欢的）
    { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
    -- 或者使用 { "ellisonleao/gruvbox.nvim", priority = 1000 },

    -- 核心插件
    { "nvim-lua/plenary.nvim", lazy = true },           -- 依赖库
    { "folke/which-key.nvim", config = true },          -- 快捷键提示
    { "windwp/nvim-autopairs", config = true },         -- 自动补全括号
    { "numToStr/Comment.nvim", config = true },         -- 快速注释

    -- 文件树
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        config = function()
            require("plugins.configs.neo-tree")
        end,
    },

    -- 模糊搜索
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("plugins.configs.telescope")
        end,
    },

    -- 语法高亮增强
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require("plugins.configs.treesitter")
        end,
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
            require("plugins.configs.cmp")
        end,
    },

    -- 悬浮终端
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        config = function()
            require("plugins.configs.toggleterm")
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
            require("lualine").setup({
                options = { theme = "catppuccin" }
            })
        end,
    },

    -- AI 辅助（可选，需要配置 API key）
    -- {
    --     "yetone/avante.nvim",
    --     build = "make",
    --     dependencies = {
    --         "nvim-lua/plenary.nvim",
    --         "MunifTanjim/nui.nvim",
    --     },
    --     config = function()
    --         require("avante").setup()
    --     end,
    -- },
})
