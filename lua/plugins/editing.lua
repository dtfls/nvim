return {
  {
    "numToStr/Comment.nvim",
    event = "VeryLazy",
    opts = {},
  },
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = false,
    },
  },
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      formatters_by_ft = {
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        json = { "prettier" },
        ruby = { "rubocop" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
      },
      format_on_save = function(bufnr)
        local ignore_filetypes = {
          c = true,
          cpp = true,
        }

        return {
          timeout_ms = 500,
          lsp_format = ignore_filetypes[vim.bo[bufnr].filetype] and "never" or "fallback",
        }
      end,
    },
    config = function(_, opts)
      require("conform").setup(opts)

      vim.keymap.set("n", "<leader>cf", function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end, { desc = "Format buffer" })
    end,
  },
}
