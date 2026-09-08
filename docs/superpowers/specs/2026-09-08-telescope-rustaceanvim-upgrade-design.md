# 设计文档：telescope 报错修复与插件版本锁定清理

日期：2026-09-08
状态：已获用户批准（含两轮修订）

## 1. 问题背景

用户频繁遇到 telescope 预览报错：

```
vim.schedule callback: .../lazy/telescope.nvim/lua/telescope/previewers/utils.lua:135:
attempt to call field 'ft_to_lang' (a nil value)
```

### 1.1 根因

- 配置 `lua/plugins/lazy.lua` 将 telescope 钉在 `tag = "0.1.8"`（commit `a0bbec2`，2024-05-24）。Lazy 只在该 tag 内更新，因此"更新到最新"后实际仍停留在 0.1.8。
- 0.1.8 的预览 Tree-sitter 高亮（`previewers/utils.lua:135` `treesitter_attach`）依赖**旧版 nvim-treesitter 私有模块**：`require("nvim-treesitter.parsers").ft_to_lang()` 与 `nvim-treesitter.configs`。
- 用户安装的 nvim-treesitter 是 2025 年重写后的 `main`（commit `5cb0114`，2026-09-07）：`nvim-treesitter/configs.lua` 已删除、`parsers.lua` 中已无 `ft_to_lang`（全树 grep 零匹配）→ `ft_to_lang` 为 nil。
- 上游结论：这是已关闭的 [nvim-telescope/telescope.nvim#3487](https://github.com/nvim-telescope/telescope.nvim/issues/3487)；0.1.x/tag 0.1.8 分支不再维护，修复在 master（[commit d8c5ed4e](https://github.com/nvim-telescope/telescope.nvim/commit/d8c5ed4e407c5c0a347d74ea091c3d56fbb2e7f2)）。master 的 `ts_highlighter` 改用 Neovim 核心 API（`vim.treesitter.language.get_lang` + `vim.treesitter.start`），与 nvim-treesitter 彻底解耦；master 要求 Neovim ≥ 0.11.7，用户环境 0.12.2 满足。

### 1.2 附带发现（用户确认后纳入范围）

- `lua/plugins/configs/telescope.lua`（唯一的 `setup()`、`file_ignore_patterns`、`<leader>fs` 绑定都在其中）**从未被 require**，是死配置。
- 插件版本锁定审计发现第二处封锁：rustaceanvim `version = "^5"`，上游最新已到 **v9.2.1**（要求 Neovim ≥ 0.12，用户 0.12.2 达标；v9 仍以 `vim.g.rustaceanvim` 为配置机制，用户现有字段有效；上游 README 自荐 `version = '^9'`）。注意 v9 中 `:RustLsp test` 已由 `testables` 取代。

## 2. 目标与非目标

目标：
1. telescope 预览不再报 `ft_to_lang` 错误（升级 master，与新版 nvim-treesitter 兼容）。
2. 消除审计发现的所有"写死版本导致无法升级"的封锁（telescope、rustaceanvim）。
3. 激活死配置 `configs/telescope.lua` 的 `file_ignore_patterns`；按键绑定统一收拢到 lazy.lua `keys`（单一来源，首次按键即可懒加载生效），本地文件中重复绑定注释掉。
4. rustaceanvim 升级到 v9 后其键位仍可用（`test` → `testables`）。

非目标（明确排除）：
- 不处理其余无人引用的 `lua/plugins/configs/*.lua` 死文件（cmp/treesitter/python/markdown/yaml/bash/neo-tree/rust——其中 rust.lua 是已被 rustaceanvim 取代的 rust-tools 旧配置）。仅记录，不激活、不删除。
- 不清理工作区未提交 WIP（autocmds/options/bash/toggleterm/lazy.lua 改动）与未跟踪杂物（`lua/test.txt`、`lua/plugins/test.txt`、`nvim.log`）。
- 不修改 `file_ignore_patterns` 的匹配语义（无锚点子串匹配是用户原意图）。
- 不把 neo-tree `branch = "v3.x"`（上游维护分支，持续更新）与 lazy.nvim 引导 `--branch=stable`（官方推荐）视为封锁。

## 3. 变更设计

### 变更 1：`lua/plugins/lazy.lua` —— telescope 块

- 删除 `tag = "0.1.8"`（跟随 master）。
- 新增 `config = function() require("plugins.configs.telescope") end`。
- `keys` 增加 `<leader>fs` → `<cmd>Telescope grep_string<CR>`（`desc` 与其他条目同风格）。
- 保留 plenary 依赖、`cmd = "Telescope"`、既有 keys。

### 变更 2：`lua/plugins/configs/telescope.lua`

- 保留 `require("telescope").setup({ defaults = { file_ignore_patterns = ... } })`。
- 顶部 `local builtin` 与全部 6 行 `vim.keymap.set`（ff/fg/fb/fh/fr/fs）注释掉，加说明注释：按键由 `lazy.lua` 的 telescope `keys` 统一管理（含 fs）。

### 变更 3：`lua/plugins/lazy.lua` —— rustaceanvim 块

- `version = "^5"` → `version = "^9"`（上游自荐写法；实现"跟随最新稳定大版本"，解除 5.x 封锁）。
- `config` 中 `<leader>rt` 的 `:RustLsp test` → `:RustLsp testables`（v9 取代 `test` 的命令，语义同为"运行测试"），其余（rd=debug、re=explainError）不动。
- 配置主体 `vim.g.rustaceanvim`（tools.float_win_config / server.on_attach / server.default_settings）保持原样——v9 兼容。
- 顺带将 `ft = { "rust" }` 与 `lazy = false` 并存的矛盾清理为仅 `lazy = false`（README v9 同款写法）。

### 变更 4：版本锁定审计结果（其余插件均无需改动）

| 插件 | 现状 | 判定 |
|---|---|---|
| telescope.nvim | `tag = "0.1.8"` | 🔧 本方案修复（删 tag → master） |
| rustaceanvim | `version = "^5"`（最新 v9.2.1） | 🔧 本方案修复（→ `^9`） |
| toggleterm.nvim | `version = "*"`（最新 v2.13.1） | ✅ 不封锁 |
| nvim-treesitter / avante.nvim | `version = false`（跟默认分支） | ✅ 不封锁 |
| neo-tree.nvim | `branch = "v3.x"` | ✅ 上游维护分支，持续更新 |
| lazy.nvim 引导 | `--branch=stable` | ✅ folke 官方推荐 |
| 其余插件（Comment/cmp 系等） | 无版本字段 | ✅ 跟默认分支 |

### 变更 5：`lazy-lock.json`

用户在真实 nvim 中执行 `:Lazy update telescope.nvim rustaceanvim` 后由 Lazy 自动写回（沙箱只读 `~/.local/share`，插件 checkout 更新须在用户侧完成）。

## 4. 数据流与执行时序

1. 本设计批准 → 修改 lazy.lua、configs/telescope.lua → git 提交（只提交本设计涉及文件）。
2. 用户在 nvim 中运行 `:Lazy update telescope.nvim rustaceanvim`（或 `:Lazy! sync`），lazy-lock.json 自动更新。
3. 重启 nvim 验证（见 §5）。

## 5. 验证方案

1. 重启 nvim，无启动报错。
2. `<leader>ff` 打开含 TS 解析器的文件（.lua/.py/.rs 等）→ 预览窗正常高亮，**不再出现 `ft_to_lang` 错误**。
3. `<leader>fs`（grep_string）可用；`file_ignore_patterns` 生效（node_modules/.git 等不再出现在 find_files 结果）。
4. 打开 .rs 文件：LSP 正常 attach（`:lua vim.lsp.get_clients()` 含 rust-analyzer），`<leader>rt` 打开测试选择（testables）、`<leader>rd`/`<leader>re` 可用。
5. 若出现上游滚动更新导致的未知报错：按 §6 回滚或单独处理。

## 6. 回滚策略

- 所有改动均在 git 仓库内：`git revert` 本次提交即可回到 0.1.8 + 未激活状态（lock 文件手动还原或由 Lazy 回退）。
- master 为滚动更新：若将来上游破坏性变更影响使用，可改用 `commit = "<sha>"` 钉住已知良好版本。

## 7. 参考

- 上游 issue：[nvim-telescope/telescope.nvim#3487](https://github.com/nvim-telescope/telescope.nvim/issues/3487)
- 修复 commit：[d8c5ed4e407c5c0a347d74ea091c3d56fbb2e7f2](https://github.com/nvim-telescope/telescope.nvim/commit/d8c5ed4e407c5c0a347d74ea091c3d56fbb2e7f2)
- telescope master README 要求：Neovim ≥ 0.11.7
- rustaceanvim v9.2.1 README：Neovim ≥ 0.12，建议 `version = '^9'`
- 本地安装版本：telescope `a0bbec2`（0.1.8）；nvim-treesitter `5cb0114`（main 重写版）；nvim 0.12.2
