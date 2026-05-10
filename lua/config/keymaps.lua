local map = vim.keymap.set

-- Normal Mode --
map('n', '<leader>o', ':source %<CR>', { desc = "Reload current file" })
map('n', '<leader>w', ':write<CR>', { desc = "Write file content " })
map('n', '<leader>q', ':quit<CR>', { desc = "Quite file" })
map('n', '<leader>Q', ':quit!<CR>', { desc = "Force Quit" })
map('n', '<leader>l', ':Lazy<CR>', { desc = "Open Lazy UI" })
map('n', '<C-h>', '<C-w><C-h>', { desc = "Switch to left window" })
map('n', '<C-j>', '<C-w><C-j>', { desc = "Switch to bottom window" })
map('n', '<C-k>', '<C-w><C-k>', { desc = "Switch to top window" })
map('n', '<C-l>', '<C-w><C-l>', { desc = "Switch to right window" })
map('n', '<C-c>', function()
  local filename = vim.fn.expand('%:t:r')
  local cmd = {
    "pwsh", "-NoExit", "-Command",
    "clang++ " .. filename .. ".cpp -o " .. filename .. ".exe; .\\" .. filename .. ".exe"
  }
  Snacks.terminal.open(cmd, {
    win = { position = "bottom" },
  })
end, { desc = "Run C++ Program" })
map('n', '<C-p>', ':!py %<CR>', { desc = "Run Python Program" })
map('n', 'Y', 'y$', { desc = "Yank to end of line" })
map('n', '<leader>nh', ':nohl<CR>', { desc = "Clear search highlights" })
map('n', '<leader>sv', '<C-w>v', { desc = "Split window vertically" })
map('n', '<leader>sh', '<C-w>s', { desc = "Split window horizontally" })
map('n', '<leader>se', '<C-w>=', { desc = "Split windows equally" })
map('n', '<leader>to', ':tabnew<CR>', { desc = "Open new tab" })
map('n', '<leader>tx', ':tabclose<CR>', { desc = "Close current tab" })
map('n', '<leader>tn', ':tabNext<CR>', { desc = "Go to next tab" })
map('n', '<leader>tp', ':tabprevious<CR>', { desc = "Go to previous tab" })

-- Insert Vode --
map('i', 'jk', '<Esc>', { desc = "Exit Insert Mode" })
map('i', '<C-h>', '<Left>', { desc = "Move Left" })
map('i', '<C-j>', '<Down>', { desc = "Move Down" })
map('i', '<C-k>', '<Up>', { desc = "Move Up" })
map('i', '<C-l>', '<Right>', { desc = "Move Right" })


-- Visual Mode --
map('v', 'J', ":m '>+1<CR>gv=gv", { desc = "Move selectd item down" })
map('v', 'K', ":m '<-2<CR>gv=gv", { desc = "Move selectd item up" })
map('v', '<', '<gv', { desc = "Indent in" })
map('v', '>', '>gv', { desc = "Indent out" })

