-- 原始 vimrc 配置，逐条迁移为 Lua 格式
local opt = vim.opt

-- 基础设置
opt.background = "dark"        -- set background=dark
opt.termguicolors = true       -- 启用真彩色（Neovim 特性）

-- 缩进设置
opt.tabstop = 4                -- set tabstop=4
opt.shiftwidth = 4             -- set shiftwidth=4
opt.expandtab = true           -- set expandtab
opt.autoindent = true          -- set autoindent

-- 行号设置
opt.number = true              -- set nu
opt.relativenumber = true      -- set rnu

-- 搜索设置
opt.incsearch = true           -- set incsearch
opt.hlsearch = true            -- 高亮搜索结果
opt.ignorecase = true          -- 搜索忽略大小写
opt.smartcase = true           -- 如果搜索包含大写，则区分大小写

-- 编码设置
opt.fileencodings = "utf-8"    -- set fileencodings=utf-8
opt.encoding = "utf-8"         -- set encoding=utf-8
opt.termencoding = "utf-8"     -- set termencoding=utf-8

-- 其他设置
opt.backspace = "indent,eol,start"  -- set backspace=2 的现代写法
opt.swapfile = false                -- 不生成 swap 文件
opt.mouse = "a"                      -- 启用鼠标支持
opt.clipboard = "unnamedplus"        -- 与系统剪贴板互通

-- 语法高亮
vim.cmd("syntax enable")
