-- 自动命令组
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- 创建用户自动命令组
local vimrc_group = augroup("MyVimrc", { clear = true })
local autocmd_group = vim.api.nvim_create_augroup("UserAutoCmds", { clear = true })

-- 1. 你的行号自动切换功能（升级版）
autocmd({ "BufEnter", "FocusGained", "InsertLeave", "WinEnter" }, {
    group = vimrc_group,
    callback = function()
        if vim.opt.number:get() and vim.api.nvim_get_mode().mode ~= "i" then
            vim.opt.relativenumber = true
        end
    end,
})

autocmd({ "BufLeave", "FocusLost", "InsertEnter", "WinLeave" }, {
    group = vimrc_group,
    callback = function()
        if vim.opt.number:get() then
            vim.opt.relativenumber = false
        end
    end,
})

-- 2. 你的记住上次编辑位置功能
vim.api.nvim_create_autocmd("BufReadPost", {
    group = autocmd_group,
    callback = function()
        -- 获取最后一次跳转的位置标记 (")
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local lnum = mark[1]
        local col = mark[2]

        -- 检查行号是否有效（大于1且不超过文件总行数）
        if lnum > 1 and lnum <= vim.api.nvim_buf_line_count(0) then
            -- 使用 pcall 安全地跳转，防止某些情况下出错
            pcall(vim.api.nvim_win_set_cursor, 0, { lnum, col })
        end
    end,
})

-- 3. DevOps 常用文件类型的特殊设置
autocmd({ "BufNewFile", "BufRead" }, {
    group = vimrc_group,
    pattern = { "*.yaml", "*.yml", "*.tpl", "*.tmpl", "*.hcl", "*.nomad" },
    callback = function()
        -- YAML 文件使用 2 空格缩进（更符合 Kubernetes 规范）
        vim.bo.tabstop = 2
        vim.bo.shiftwidth = 2
    end,
})

autocmd({ "BufNewFile", "BufRead" }, {
    group = vimrc_group,
    pattern = { "Dockerfile", "*.dockerfile", "Containerfile" },
    callback = function()
        -- Dockerfile 语法检测
        vim.bo.filetype = "dockerfile"
    end,
})

-- 4. 新建文件时自动插入模板（可选）
autocmd("BufNewFile", {
    group = vimrc_group,
    pattern = "*.sh",
    callback = function()
        local lines = {
            "#!/bin/bash",
            "# -*- coding: utf-8 -*-",
            "",
            "set -euo pipefail",
            "",
        }
        vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
        vim.api.nvim_win_set_cursor(0, { #lines + 1, 0 })
    end,
})

