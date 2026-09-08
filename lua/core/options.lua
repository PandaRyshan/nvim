-- 你的原始 vimrc 配置，逐条迁移为 Lua 格式
local opt = vim.opt

-- 基础设置
opt.background = "dark"        -- set background=dark
opt.termguicolors = true       -- 启用真彩色（Neovim 特性）

-- 缩进设置
opt.tabstop = 4                -- set tabstop=4
opt.shiftwidth = 4             -- set shiftwidth=4
opt.expandtab = true           -- set expandtab
opt.autoindent = true          -- set autoindent
opt.smartindent = true         -- 添加 smartindent

-- 行号设置
opt.number = true              -- set nu
opt.relativenumber = true      -- set rnu

-- 搜索设置
opt.incsearch = true           -- set incsearch
opt.hlsearch = true            -- 高亮搜索结果
opt.ignorecase = true          -- 搜索忽略大小写
opt.smartcase = true           -- 如果搜索包含大写，则区分大小写

-- 编码设置 - 修复：分开设置，避免使用不兼容的格式
opt.fileencoding = "utf-8"     -- 单个文件的编码
-- opt.fileencodings = "utf-8"  -- 这行可能导致问题，改用下面的方式
vim.o.fileencodings = "utf-8"  -- 使用 vim.o 替代 vim.opt 尝试

opt.encoding = "utf-8"         -- set encoding=utf-8
-- opt.termencoding = "utf-8"   -- 在 Neovim 中 termencoding 已被废弃，注释掉

-- 其他设置
opt.backspace = "indent,eol,start"  -- set backspace=2 的现代写法
opt.swapfile = false                -- 不生成 swap 文件
opt.mouse = "a"                      -- 启用鼠标支持
opt.clipboard = "unnamedplus"        -- 与系统剪贴板互通
-- opt.clipboard = "unnamed"         -- 如果上面不行，试试这个

-- 界面设置
opt.wrap = false                     -- 不自动换行
opt.cursorline = true                -- 高亮当前行
opt.showmode = false                 -- 不显示模式（状态栏会显示）
opt.showcmd = true                   -- 显示部分命令
opt.showmatch = true                 -- 显示匹配的括号
opt.matchtime = 1                    -- 匹配括号显示时间（1/10秒）

-- 文件设置
opt.fileformat = "unix"              -- 文件格式
opt.fileformats = "unix,dos,mac"     -- 支持的文件格式列表

-- 历史记录
opt.history = 1000                    -- 命令历史记录数量

opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,resize,winpos"

-- 语法高亮
vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")   -- 启用文件类型检测

-- 会话和标记保存设置
-- '100 : 保存最近 100 个文件的标记
-- <50  : 保存最多 50 行的寄存器内容
-- s10  : 保存最多 10KB 的寄存器内容
-- h    : 禁用搜索历史高亮（可选，如果你不需要）
-- /    : 保存搜索历史（可选）
vim.opt.shada = "'100,<50,s10,h,/100"
