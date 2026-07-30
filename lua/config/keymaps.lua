-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Picker for hidden & ignored files
vim.keymap.set("n", "<leader>fI", function()
  Snacks.picker.files({
    hidden = true,
    ignored = true,
  })
end, { desc = "Find all files (including ignored)" })

-- To print current file path
-- `<leader>fp` seems to be used
-- vim.keymap.set("n", "<leader>Np", function()
--   print(vim.fn.expand("%:p"))
-- end, { desc = "Print current file path" })
