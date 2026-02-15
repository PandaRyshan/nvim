-- 主入口文件，按顺序加载各个模块
require("core.options")    -- 你的原始配置迁移
require("core.keymaps")    -- 你的快捷键
require("core.autocmds")   -- 你的自动命令

-- Theme
vim.cmd.colorscheme("catppuccin")

-- 加载插件管理器
require("plugins.lazy")
