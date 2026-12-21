return {
  {
    "folke/lazy.nvim",
    optional = true,
    init = function()
      if not vim.g.neovide then return end
      vim.g.neovide_transparency = 0.95
      vim.g.neovide_cursor_animation_length = 0.05
      vim.g.neovide_cursor_trail_size = 0.3
      vim.g.neovide_scroll_animation_length = 0.1
      vim.o.guifont = "JetBrainsMono Nerd Font:h14"
    end,
  },
}
