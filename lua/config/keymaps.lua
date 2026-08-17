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

-- ========================= AI =========================
-- Toggle auto complete (AI completion)
-- vim.keymap.set("n", "<leader>uo", "<cmd>Minuet virtualtext toggle<cr>", {
--   desc = "Toggle AI Completion",
-- })

local ai_completion_enabled = true

Snacks.toggle
  .new({
    name = "AI Completion",

    get = function()
      return ai_completion_enabled
    end,

    set = function(value)
      ai_completion_enabled = value

      local virtualtext = require("minuet.virtualtext")

      if value then
        virtualtext.action.enable_auto_trigger()
      else
        virtualtext.action.disable_auto_trigger()
      end
    end,
  })
  :map("<leader>uo")
