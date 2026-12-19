local map = vim.keymap.set

-- Exit visual mode
map("x", "jk", "<Esc>", { desc = "Exit visual mode" })

-- Line start and end
map({ "n", "x", "o" }, "gh", "0", { desc = "Go to Line Start" })
map({ "n", "x", "o" }, "gl", "$", { desc = "Go to Line End" })

-- Tab management
map("n", "<A-h>", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
map("n", "<A-l>", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader>tn", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader>tc", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader>to", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
map("n", "<leader>tm", "<cmd>tabmove<cr>", { desc = "Move Tab to End" })
map("n", "<leader>ts", "<cmd>tab split<cr>", { desc = "Open Current Buffer in New Tab" })
map("n", "<leader>tf", "<cmd>tabedit %<cr>", { desc = "Open Current File in New Tab" })
for i = 1, 9 do
  map("n", "<leader>t" .. i, "<cmd>tabnext " .. i .. "<cr>", { desc = "Go to Tab " .. i })
end

-- Toggle mini.pairs
map("n", "<leader>mp", function()
  vim.g.minipairs_disable = not vim.g.minipairs_disable
end, { desc = "Toggle Mini Pairs" })

-- UndoTree with fallback to Snacks undo picker
map("n", "<leader>uu", function()
  if pcall(vim.cmd.packadd, "nvim.undotree") and vim.fn.exists(":Undotree") == 2 then
    vim.cmd("Undotree")
  else
    Snacks.picker.undo()
  end
end, { desc = "Open UndoTree" })

-- Free <leader>l prefix for <leader>lg lazygit
pcall(vim.keymap.del, "n", "<leader>l")
map("n", "<leader>ll", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- Prevent accidental command-line window triggers
map({ "n", "v" }, "q:", "<nop>")
map({ "n", "v" }, "q/", "<nop>")
map({ "n", "v" }, "q?", "<nop>")
