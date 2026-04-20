return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local languages = {
        "bash",
        "css",
        "embedded_template",
        "html",
        "javascript",
        "jsdoc",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "query",
        "regex",
        "ruby",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      }

      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      local treesitter_group = vim.api.nvim_create_augroup("user_treesitter", { clear = true })

      vim.api.nvim_create_autocmd("FileType", {
        group = treesitter_group,
        pattern = {
          "bash",
          "css",
          "eruby",
          "html",
          "javascript",
          "javascriptreact",
          "json",
          "lua",
          "markdown",
          "query",
          "regex",
          "ruby",
          "typescript",
          "typescriptreact",
          "vim",
          "yaml",
        },
        callback = function(event)
          pcall(vim.treesitter.start, event.buf)

          if vim.bo[event.buf].filetype ~= "markdown" then
            vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })

      vim.api.nvim_create_user_command("TSInstallMain", function()
        require("nvim-treesitter").install(languages):wait(300000)
      end, { desc = "Install main Treesitter parsers" })
    end,
  },
}
