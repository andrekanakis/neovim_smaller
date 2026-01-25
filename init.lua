-- %%%%%% PLUGINS
vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/projekt0n/github-nvim-theme" },
  { src = "https://github.com/lukas-reineke/indent-blankline.nvim" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  { src = "https://github.com/mrcjkb/rustaceanvim"},
  { src = "https://github.com/lewis6991/gitsigns.nvim" }, 
  { src = "https://github.com/projekt0n/github-nvim-theme" },
})

require("rustaceanvim")
require("ibl").setup()
require("plenary") -- Telescope dependency
require("telescope").setup({
  defaults = {
    mappings = {
      i = {
        ["<C-d>"] = require("telescope.actions").delete_buffer,
      },
      n = {
        ["dd"] = require("telescope.actions").delete_buffer,
      },
    },
  },
})
require("gitsigns").setup({
  signs = {
    add = { text = "+" },
    change = { text = "~" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
  },
})

vim.cmd.colorscheme("github_dark_dimmed")
vim.lsp.enable({ "clangd", "gopls", "ty", "ruff", "tsgo", })

-- %%%%%% OPTS
-- basic
vim.opt.number           = true     -- show absolute line numbers
vim.opt.relativenumber   = true     -- show relative line numbers
vim.opt.cursorline       = true     -- highlight the screen line of the cursor
vim.opt.wrap             = false    -- disable line wrapping
vim.opt.scrolloff        = 10       -- minimum lines to keep above and below cursor
vim.opt.sidescrolloff    = 8        -- minimum columns to keep left and right of cursor

-- indentation
vim.opt.tabstop          = 2        -- number of spaces that a <Tab> in the file counts for
vim.opt.shiftwidth       = 2        -- number of spaces to use for each step of (auto)indent
vim.opt.softtabstop      = 2        -- number of spaces that a <Tab> counts for while editing
vim.opt.expandtab        = true     -- convert tabs to spaces
vim.opt.smartindent      = true     -- smart autoindenting when starting a new line
vim.opt.autoindent       = true     -- copy indent from current line when starting a new line

-- search
vim.opt.ignorecase       = true     -- ignore case in search patterns
vim.opt.smartcase        = true     -- override 'ignorecase' if search contains uppercase
vim.opt.incsearch        = true     -- show search matches as you type
vim.opt.hlsearch         = true    -- do not highlight all search matches

-- visual
vim.opt.termguicolors    = true     -- enable 24-bit RGB color in the TUI
vim.opt.signcolumn       = "yes"    -- always show the sign column to avoid text shifting
vim.opt.colorcolumn      = "80"    -- highlight column as a guide
vim.opt.showmatch        = true     -- briefly jump to matching bracket
vim.opt.matchtime        = 2        -- time (tenths of a second) to show the matching bracket
vim.opt.completeopt      = "menuone,noinsert,noselect" -- options for insert mode completion
vim.opt.showmode         = true     -- show the mode (e.g., -- INSERT --) in command line
vim.opt.pumheight        = 10       -- maximum number of items to show in the popup menu
vim.opt.pumblend         = 10       -- pseudo-transparency for the popup menu
vim.opt.conceallevel     = 0        -- show text normally (no concealing)
vim.opt.lazyredraw       = true     -- do not redraw while executing macros, registers, and other commands
vim.opt.synmaxcol        = 300      -- do not syntax highlight long lines beyond this column

-- files
vim.opt.backup           = false    -- do not keep a backup file after overwriting a file
vim.opt.writebackup      = false    -- do not keep a backup file while editing
vim.opt.swapfile         = false    -- do not use a swapfile for the buffer
vim.opt.undofile         = true     -- enable persistent undo so undo history survives file close
vim.opt.undodir          = vim.fn.expand('~/.vim/undodir') -- directory where undo files are stored
vim.opt.autoread         = true     -- automatically read a file when changed outside of Vim

-- behavior
vim.opt.mouse            = 'a'      -- enable mouse support in all modes
vim.opt.clipboard        = "unnamedplus" -- use the system clipboard for all operations
vim.opt.encoding         = "UTF-8"  -- set default encoding to UTF-8
vim.opt.splitbelow       = true     -- new horizontal splits go below the current window
vim.opt.splitright       = true     -- new vertical splits go to the right of the current window
vim.opt.winborder        = "rounded" -- set window border style to rounded (Neovim 0.12+)
vim.opt.splitbelow       = true     -- horizontal splits go below
vim.opt.splitright       = true     -- veritcal spltis go right
vim.opt.iskeyword:append("-")       -- treat word-word as one word
vim.opt.path:append("**")           -- include subdirs in path

-- %%%%%% KEYBINDS
local opts = { noremap = true, silent = true }
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Jumping
vim.keymap.set('n', 'n', 'nzzzv', opts)    -- Keep cursor in middle when jumping forward
vim.keymap.set('n', 'N', 'Nzzzv', opts)    -- Keep cursor in middle when jumping backward
vim.keymap.set('n', '<C-d>', '<C-d><zz', opts)   -- Cursor in middle when jumping half page down
vim.keymap.set('n', '<C-u>', '<C-u>zz', opts)    -- Cursor in middle when jumping half page up

-- Windows
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Move lines up/down
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Better indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Quick file navigation, if I stop using Oil and Pick
vim.keymap.set("n", "<leader>fe", ":Explore<CR>", { desc = "Open file explorer" })
vim.keymap.set("n", "<leader>ff", ":find ", { desc = "Find file" })

-- Terminal
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>')

-- plugin binds
-- Telescope
vim.keymap.set('n', '<leader>/', ':Telescope current_buffer_fuzzy_find<CR>', { desc = "Search Buffer" })
vim.keymap.set('n', '<leader>tg', ':Telescope live_grep<CR>', { desc = "[G]rep" })
vim.keymap.set('n', '<leader>tq', ':Telescope diagnostics<CR>', { desc = "[Q]uickfix Diagnostics" })
vim.keymap.set('n', '<leader>tf', ':Telescope find_files<CR>', { desc = "[F]ind files" })
vim.keymap.set('n', '<leader>tb', ':Telescope buffers<CR>', { desc = "[B]uffer lookup" })
vim.keymap.set('n', '<leader>tm', ':Telescope marks<CR>', { desc = "[M]arks" })

-- Gitsigns
vim.keymap.set('n', '<leader>hb', ':Gitsigns blame_line<CR>', { desc = "git hunk [B]lame" })
vim.keymap.set('n', '<leader>hd', ':Gitsigns preview_hunk<CR>', { desc = "git hunk [D]iff" })
vim.keymap.set('n', '<leader>h[', ':Gitsigns prev_hunk<CR>', { desc = "git prev hunk [" })
vim.keymap.set('n', '<leader>hp', ':Gitsigns prev_hunk<CR>', { desc = "git [p]rev hunk" })
vim.keymap.set('n', '<leader>h]', ':Gitsigns next_hunk<CR>', { desc = "git next hunk ]" })
vim.keymap.set('n', '<leader>hn', ':Gitsigns next_hunk<CR>', { desc = "git [n]ext hunk" })

-- LSP
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = "[F]ormat" })    -- format with lsp
vim.keymap.set({ 'n', 'x' }, '<leader>la', vim.lsp.buf.code_action, { desc = '[A]ction' }) -- Code Action
vim.keymap.set('n', '<leader>lr', vim.lsp.buf.rename, { desc = "[R]ename" })   -- Rename
vim.keymap.set('n', '<leader>lD', vim.lsp.buf.declaration, { desc = "[D]eclaration" })    -- Goto Declaration
vim.keymap.set('n', '<leader>ld', vim.lsp.buf.definition, { desc = "[d]efinition" })    -- Goto Definition

-- Go, if err != nil
vim.keymap.set("n","<leader>ee", "oif err != nil {<CR>}<Esc>Oreturn err<Esc>")

-- Completion
vim.keymap.set('i', '<C-Space>', '<C-x><C-o>', { noremap = true, silent = true })

vim.keymap.set('i', '<Tab>', function() -- Use Tab to go next suggestion for autocomplete
  return vim.fn.pumvisible() == 1 and '<C-n>' or '<Tab>'
end, { expr = true, noremap = true })

vim.keymap.set('i', '<S-Tab>', function() -- Use S-Tab to go previous suggestion for autocomplete
  return vim.fn.pumvisible() == 1 and '<C-p>' or '<S-Tab>'
end, { expr = true, noremap = true })

vim.keymap.set('i', '<CR>', function() -- Solution when not using autopairs
  return vim.fn.pumvisible() == 1 and '<C-y>' or '<CR>'
end, { expr = true, noremap = true })

-- custom surround
vim.keymap.set("v", "(", "c(<C-r>\")", { noremap = true, silent = true })
vim.keymap.set("v", "[", "c[<C-r>\"]", { noremap = true, silent = true })
vim.keymap.set("v", "{", "c{<C-r>\"}", { noremap = true, silent = true })
vim.keymap.set("v", "'", "c'<C-r>\"'", { noremap = true, silent = true })
vim.keymap.set("v", '"', 'c"<C-r>\""', { noremap = true, silent = true })

-- %%%%%% AUTOCMDS
local augroup = vim.api.nvim_create_augroup("UserConfig", {})
-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Return to last edit position when opening files
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    local line = mark[1]
    local ft = vim.bo.filetype
    if line > 0 and line <= lcount
      and vim.fn.index({ "commit", "gitrebase", "xxd" }, ft) == -1
      and not vim.o.diff then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Set filetype-specific settings
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "lua", "python", "c", "cpp"},
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
  end,
})

