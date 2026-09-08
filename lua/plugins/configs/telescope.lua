-- telescope 全局配置
-- 本文件由 lazy.lua 中 telescope 插件块的 config 加载：
--   config = function() require("plugins.configs.telescope") end
--
-- ⚠️ 快捷键绑定统一由 lazy.lua 的 telescope.keys 管理（含 <leader>fs，
-- 需在 telescope 懒加载前生效），此处不再重复绑定。旧绑定注释保留备查。

require("telescope").setup({
    defaults = {
        file_ignore_patterns = { "node_modules", ".git", "vendor", "dist" },
    },
})

-- 旧按键绑定（已迁移至 lazy.lua telescope.keys，请勿重复启用）
-- local builtin = require("telescope.builtin")
-- vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
-- vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
-- vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
-- vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})
-- vim.keymap.set("n", "<leader>fr", builtin.oldfiles, {})
-- vim.keymap.set("n", "<leader>fs", builtin.grep_string, {})  -- 搜索当前光标下的词
