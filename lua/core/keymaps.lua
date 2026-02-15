-- 快捷键映射
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- 设置 leader 键为空格
vim.g.mapleader = " "

-- 你的原始 w!! 命令（保存为 sudo）
map("c", "w!!", "w !sudo tee > /dev/null %", { noremap = true })

-- 基础快捷键
map("n", "<leader>w", ":w<CR>", opts)           -- 保存文件
map("n", "<leader>q", ":q<CR>", opts)           -- 退出
map("n", "<leader>h", ":nohlsearch<CR>", opts)  -- 取消搜索高亮

-- 窗口导航
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- 缓冲区导航
map("n", "<S-l>", ":bnext<CR>", opts)
map("n", "<S-h>", ":bprevious<CR>", opts)
map("n", "<leader>bd", ":bdelete<CR>", opts)    -- 关闭当前缓冲区

-- 保持选中状态下的缩进
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

-- 移动选中的行（在可视模式下）
map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

-- 复制到系统剪贴板
map({ "n", "v" }, "<leader>y", '"+y', opts)
map({ "n", "v" }, "<leader>Y", '"+Y', opts)
map({ "n", "v" }, "<leader>p", '"+p', opts)

-- 查看 lsp warning
map("n", "<leader>E", vim.diagnostic.open_float, {
    noremap = true,
    silent = true,
    desc = "Show diagnostic"  -- 添加 desc
})
