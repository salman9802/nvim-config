-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- ========================= Searching =========================
-- Picker for hidden & ignored files
vim.keymap.set("n", "<leader>fI", function()
  Snacks.picker.files({
    hidden = true,
    ignored = true,
  })
end, { desc = "Find all files (including ignored)" })

-- ========================= AI =========================
-- Toggle auto complete (AI completion)
-- vim.keymap.set("n", "<leader>ai", function()
--   require("minuet").toggle_auto_complete()
-- end, { desc = "Toggle AI Completion" })

vim.keymap.set("n", "<leader>uo", "<cmd>Minuet virtualtext toggle<cr>", {
  desc = "Toggle AI Completion",
})
