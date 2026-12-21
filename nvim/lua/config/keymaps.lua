local map = vim.keymap.set

-- ── Buffer navigation ─────────────────────────────────────────────────
map("n", ",bb", "<cmd>b#<cr>",          { desc = "Alternate buffer" })
map("n", ",n",  "<cmd>bnext<cr>",       { desc = "Next buffer" })
map("n", ",q",  "<cmd>bprev<cr>",       { desc = "Prev buffer" })
map("n", ",bf", "<cmd>bfirst<cr>",      { desc = "First buffer" })
map("n", ",bl", "<cmd>blast<cr>",       { desc = "Last buffer" })
map("n", ",bw", "<cmd>w<bar>bd<cr>",    { desc = "Write + delete buffer" })
map("n", ",d",  "<cmd>bd!<cr>",         { desc = "Force delete buffer" })
map("n", ",e",  "<cmd>enew<cr>",        { desc = "New empty buffer" })

-- ── Window management ─────────────────────────────────────────────────
map("n", ",s",  "<cmd>split<cr>",       { desc = "Horizontal split" })
map("n", ",v",  "<cmd>vsplit<cr>",      { desc = "Vertical split" })
map("n", ",wx", "<cmd>close<cr>",       { desc = "Close window" })
map("n", ",w<", "<cmd>vertical resize -5<cr>")
map("n", ",w>", "<cmd>vertical resize +5<cr>")
map("n", ",w-", "<cmd>resize -5<cr>")
map("n", ",w+", "<cmd>resize +5<cr>")

-- ── Commentary (vim-style with " key) ─────────────────────────────────
map("n", '"', "<cmd>lua require('Comment.api').toggle.linewise.current()<cr>")
map("v", '"', "<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<cr>")

-- ── Line moving (Alt-j/k) ─────────────────────────────────────────────
map("n", "<A-j>", "<cmd>move .+1<cr>==",              { desc = "Move line down" })
map("n", "<A-k>", "<cmd>move .-2<cr>==",              { desc = "Move line up" })
map("i", "<A-j>", "<esc><cmd>move .+1<cr>==gi",       { desc = "Move line down" })
map("i", "<A-k>", "<esc><cmd>move .-2<cr>==gi",       { desc = "Move line up" })
map("v", "<A-j>", ":move '>+1<cr>gv=gv",              { desc = "Move selection down" })
map("v", "<A-k>", ":move '<-2<cr>gv=gv",              { desc = "Move selection up" })

-- ── Telescope (replaces CtrlP) ────────────────────────────────────────
map("n", ",pp", "<cmd>Telescope find_files<cr>",      { desc = "Find files" })
map("n", ",pm", "<cmd>Telescope oldfiles<cr>",         { desc = "Recent files (MRU)" })
map("n", ",pb", "<cmd>Telescope buffers<cr>",          { desc = "Buffers" })

-- ── Diagnostics (replaces Neomake nav) ───────────────────────────────
map("n", ",<Space>n", vim.diagnostic.goto_next,       { desc = "Next diagnostic" })
map("n", ",<Space>p", vim.diagnostic.goto_prev,       { desc = "Prev diagnostic" })

-- ── Increment number (C-a taken by tmux) ─────────────────────────────
map("n", "<C-s>", "<C-a>", { desc = "Increment number" })

-- ── Misc ──────────────────────────────────────────────────────────────
map("n", "Q",    "gq",                                { desc = "Format with gq" })
map("n", ",3",   "<cmd>set relativenumber!<cr>",      { desc = "Toggle relative numbers" })
map("n", "<F5>", "<cmd>source $MYVIMRC<cr>",          { desc = "Re-source config" })
map("n", "<F6>", "<cmd>set hlsearch!<cr>",            { desc = "Toggle search highlight" })
map("n", "<F7>", "<cmd>UndotreeToggle<cr>",           { desc = "Undotree" })
map("n", ",f",   "zf%",                               { desc = "Create fold" })

-- ── EasyAlign ────────────────────────────────────────────────────────
map("n", "ga",   "<Plug>(EasyAlign)",                 { desc = "EasyAlign motion" })
map("v", "<Enter>", "<Plug>(EasyAlign)",              { desc = "EasyAlign selection" })

-- ── Colorizer toggle ─────────────────────────────────────────────────
map("n", ",tc", "<cmd>ColorizerToggle<cr>",           { desc = "Toggle colorizer" })

-- ── Visual: search selection ──────────────────────────────────────────
map("v", "/", 'y/<C-r>"<cr>', { desc = "Search selection" })

-- ── Visual: word count ────────────────────────────────────────────────
map("v", ",w", "y:echo system('echo -n ' . shellescape(@@) . ' | wc -w') . ' words'<cr>",
  { desc = "Word count selection" })

-- ── Cmdline: expand buffer directory ─────────────────────────────────
vim.cmd([[cabbrev %% <C-r>=expand('%:h')<cr>]])

-- ── Sudo write ───────────────────────────────────────────────────────
vim.cmd([[cabbrev w!! w !sudo tee % > /dev/null]])
