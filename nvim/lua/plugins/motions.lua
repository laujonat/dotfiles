return {
  -- camelCase-aware w/b/e motions
  {
    "chrisgrieser/nvim-spider",
    keys = {
      { "w", "<cmd>lua require('spider').motion('w')<cr>", mode = { "n", "o", "x" } },
      { "e", "<cmd>lua require('spider').motion('e')<cr>", mode = { "n", "o", "x" } },
      { "b", "<cmd>lua require('spider').motion('b')<cr>", mode = { "n", "o", "x" } },
    },
  },
  -- Undotree
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
  },
  -- EasyAlign
  {
    "junegunn/vim-easy-align",
    keys = {
      { "ga", "<Plug>(EasyAlign)", mode = { "n", "x" } },
      { "<Enter>", "<Plug>(EasyAlign)", mode = "x" },
    },
  },
  -- Hex color preview
  {
    "norcalli/nvim-colorizer.lua",
    cmd = { "ColorizerToggle", "ColorizerAttachToBuffer" },
    opts = { "*" },
  },
}
