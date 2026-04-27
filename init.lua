
-- Local Variables
local opt = vim.opt
vim.g.mapleader = " "

-- Line numbers 
opt.number = true           -- Show line numbers
opt.relativenumber = true   -- Show relative line numbers

-- Indentation
opt.tabstop = 4             -- Number of spaces a tab counts for
opt.shiftwidth = 4          -- Number of spaces for auto-indent
opt.expandtab = true        -- Convert tabs to spaces
opt.smartindent = true      -- Smart auto-indenting
opt.autoindent = true

-- Search settings
opt.ignorecase = true       -- Ignore case when searching
opt.smartcase = true        -- Unless you use capital letters
opt.hlsearch = true         -- Highlight search results

-- UI improvements
opt.cursorline = true       -- Highlight current line
opt.termguicolors = true    -- Better colors
opt.wrap = false            -- Don't wrap long lines

-- Clipboard
opt.clipboard = 'unnamedplus' -- Use system clipboard

-- Better experience
opt.scrolloff = 8           -- Keep 8 lines visible above/below cursor
opt.signcolumn = 'yes'      -- Always show sign column (prevents shifting)
opt.splitright = true       -- When splitting, go to right
opt.splitbelow = true       -- When spitting, go below
opt.winborder = 'rounded'

------ Lazy.Vim ------
require("config.lazy")

------ Remaps ------
require("config.keymaps")

------ Auto Commands ------
require("config.autocmd")

------ LSP ------
require("config.lsp")
