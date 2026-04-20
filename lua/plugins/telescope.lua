return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "nvim-telescope/telescope-ui-select.nvim",
    },
    config = function()
      local actions = require("telescope.actions")
      local telescope = require("telescope")
      local themes = require("telescope.themes")

      telescope.setup({
        defaults = {
          prompt_prefix = "  ",
          selection_caret = "  ",
          sorting_strategy = "ascending",
          path_display = { "truncate" },
          layout_config = {
            prompt_position = "top",
            horizontal = {
              preview_width = 0.55,
            },
            width = 0.92,
            height = 0.88,
          },
          mappings = {
            i = {
              ["<esc>"] = actions.close,
            },
          },
          vimgrep_arguments = {
            "rg",
            "--color=never",
            "--no-heading",
            "--with-filename",
            "--line-number",
            "--column",
            "--smart-case",
            "--hidden",
            "--glob",
            "!.git",
          },
        },
        pickers = {
          find_files = {
            hidden = true,
            find_command = {
              "rg",
              "--files",
              "--hidden",
              "-g",
              "!.git",
            },
          },
          buffers = themes.get_ivy({
            previewer = false,
          }),
          oldfiles = themes.get_ivy({
            previewer = false,
          }),
          commands = themes.get_dropdown({}),
          keymaps = themes.get_dropdown({}),
          help_tags = themes.get_ivy({}),
        },
        extensions = {
          ["ui-select"] = themes.get_dropdown({}),
        },
      })

      telescope.load_extension("ui-select")
    end,
  },
}
