-- Python 开发增强
return {
  -- Python 虚拟环境管理
  {
    "linux-cultist/venv-selector.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    opts = {},
    keys = {
      { "<leader>pv", ":VenvSelect<CR>", desc = "选择 Python 虚拟环境" },
    },
  },

  -- Python 调试支持（配合 nvim-dap）
  {
    "mfussenegger/nvim-dap-python",
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    config = function()
      require("dap-python").setup("python3")
    end,
    ft = { "python" },
  },

  -- 代码格式化
  {
    "psf/black",
    ft = { "python" },
    build = ":BlackInstall",
  }
}
