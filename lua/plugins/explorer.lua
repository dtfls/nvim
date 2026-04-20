return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      close_if_last_window = false,
      popup_border_style = "rounded",
      filesystem = {
        hijack_netrw_behavior = "open_default",
        follow_current_file = {
          enabled = false,
          leave_dirs_open = false,
        },
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
          hide_ignored = false,
          hide_hidden = false,
        },
        window = {
          position = "right",
          width = 36,
          mappings = {
            ["d"] = "delete",
            ["r"] = "rename",
          },
        },
      },
      window = {
        position = "right",
        width = 36,
      },
      default_component_configs = {
        indent = {
          with_markers = true,
          indent_marker = "│",
          last_indent_marker = "└",
          expander_collapsed = "",
          expander_expanded = "",
        },
      },
    },
  },
}
