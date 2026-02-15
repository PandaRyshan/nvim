-- Neovim 0.11+ 的 LSP 配置（完全使用新 API，不依赖 lspconfig）
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- 为 LSP 添加快捷键
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
        local opts = { buffer = ev.buf }
        
        -- 常用 LSP 快捷键
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
        vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
        
        -- 显示 LSP 状态
        vim.keymap.set("n", "<leader>li", ":LspInfo<CR>", opts)
    end,

    -- 让 Ruff 和 Pyright 各司其职
    group = vim.api.nvim_create_augroup('lsp_attach_disable_ruff_hover', { clear = true }),
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client == nil then return end
        
        if client.name == 'ruff' then
            -- 禁用 Ruff 的悬停功能，让 Pyright 负责
            client.server_capabilities.hoverProvider = false
        elseif client.name == 'basedpyright' then
            -- 禁用 Pyright 的格式化、导入组织功能，让 Ruff 负责
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
        end
    end,
})

-- 定义基础 LSP 配置（所有 server 共享）
vim.lsp.config("*", {
    capabilities = capabilities,
})

-- YAML 特殊配置
vim.lsp.config("yamlls", {
    capabilities = capabilities,
    settings = {
        yaml = {
            schemas = {
                ["https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/v1.28.0/all.json"] = "*.k8s.yaml",
                ["https://raw.githubusercontent.com/instrumenta/kubernetes-json-schema/master/v1.18.0-standalone-strict/all.json"] = "*.k8s.yml",
                ["http://json.schemastore.org/github-workflow"] = ".github/workflows/*",
                ["http://json.schemastore.org/github-action"] = ".github/actions/*",
                ["http://json.schemastore.org/ansible-playbook"] = "*play*.yml",
            },
        },
    },
})

-- 启用各个语言的 LSP
-- 这些 server 需要通过 mason 安装
local servers = {
    "terraformls",
    "yamlls",      -- 会使用上面定义的配置
    "bashls",
    "basedpyright",
    "ruff",
    "gopls",
    "jsonls",
    "lua_ls",
    "dockerls"
}

-- 启用所有 server
for _, server in ipairs(servers) do
    vim.lsp.enable(server)
end

-- 返回空表，因为这是配置文件
return {}

