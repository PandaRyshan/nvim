-- Markdown 增强配置
return {
  -- 预览插件（二选一）
  {
    "OXY2DEV/markview.nvim",
    lazy = false, -- 立即加载
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons"
    },
    opts = {
      preview = {
        enable = true,
        filetypes = { "markdown" }
      },
      frontmatter = {
        enable = true,  -- 支持 YAML/Toml frontmatter [citation:8]
        style = "obsidian"  -- Obsidian 风格
      }
    }
  },
  
  -- 或者使用这个（更轻量）
  -- {
  --   "MeanderingProgrammer/render-markdown.nvim",
  --   opts = {},
  --   ft = { "markdown" }
  -- },

  -- Markdown 笔记管理（可选，很实用）[citation:9]
  {
    "y3owk1n/dotmd.nvim",
    version = "*",
    opts = {
      root_dir = "~/notes",  -- 你的笔记目录
      default_split = "float",
      templates = {
        notes = function(title)
          return {
            "---",
            "title: " .. title,
            "created: " .. os.date("%Y-%m-%d %H:%M"),
            "tags: ",
            "---",
            "",
            "# " .. title,
            "",
          }
        end,
      }
    },
    cmd = {
      "DotMdCreateNote",
      "DotMdCreateJournal",
      "DotMdPick",
    },
    keys = {
      { "<leader>mn", ":DotMdCreateNote<CR>", desc = "新建笔记" },
      { "<leader>mj", ":DotMdCreateJournal<CR>", desc = "新建日记" },
      { "<leader>mf", ":DotMdPick<CR>", desc = "查找笔记" },
    }
  }
}
