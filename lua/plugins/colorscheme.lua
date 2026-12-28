return {
  {
    "shaunsingh/nord.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.nord_contrast = true
      vim.g.nord_borders = true
      vim.g.nord_disable_background = true -- transparent
      vim.g.nord_italic = true
      vim.g.nord_bold = true
      vim.g.nord_uniform_diff_background = true
      vim.g.nord_cursor_line_number_background = true

      -- The non-matching path segment in file pickers (Snacks) links to
      -- NonText by default, which nord.nvim renders almost invisible
      -- (nord1, meant for UI chrome) especially with a transparent
      -- background. Re-link it to Comment for a readable, still-dimmed path.
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "nord",
        callback = function()
          vim.api.nvim_set_hl(0, "SnacksPickerDir", { link = "Comment" })
        end,
      })
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "nord",
    },
  },
}
