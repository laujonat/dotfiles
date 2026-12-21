-- Leader must be set before lazy loads
vim.g.mapleader = ","
vim.g.maplocalleader = ","

local opt = vim.opt

-- Indentation
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smarttab = true
opt.autoindent = true
opt.smartindent = true

-- Display
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.scrolloff = 5
opt.sidescrolloff = 5
opt.ruler = true
opt.showcmd = true
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

-- Search
opt.hlsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.magic = true

-- Editing
opt.backspace = "indent,eol,start"
opt.mouse = "a"
opt.clipboard = "unnamedplus"

-- Undo / backup
opt.undofile = true
opt.undodir = vim.fn.stdpath("config") .. "/undodir"
opt.undolevels = 100
opt.history = 1000

-- Folding
opt.foldenable = true
opt.foldmethod = "indent"
opt.foldlevelstart = 2
opt.foldnestmax = 5

-- Buffers
opt.hidden = true
opt.autoread = true

-- Encoding
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.fileformats = "unix,dos,mac"

-- Misc
opt.lazyredraw = true
opt.ttimeoutlen = 100
opt.sessionoptions:remove("options")
opt.complete:remove("i")

-- Markdown: don't treat underscores as italic
vim.g.markdown_syntax_conceal = 0

-- Ensure undo dir exists
vim.fn.mkdir(vim.fn.stdpath("config") .. "/undodir", "p")
