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

-- ========== Working ==========
-- vim.keymap.set("n", "<leader>uo", "<cmd>Minuet virtualtext toggle<cr>", {
--   desc = "Toggle AI Completion",
-- })

-- ========== Working ==========
-- local ai_completion_enabled = true
--
-- vim.keymap.set("n", "<leader>uo", function()
--   ai_completion_enabled = not ai_completion_enabled
--
--   if ai_completion_enabled then
--     require("minuet.virtualtext").action.enable_auto_trigger()
--   else
--     require("minuet.virtualtext").action.disable_auto_trigger()
--   end
-- end, {
--   -- desc = "AI Completion",
--   desc = function()
--     --   if(ai_completion_enabled) return "󰨚 Toggle AI Completion"
--     -- else return "󰨚 Toggle AI Completion"
--     -- return ai_completion_enabled ? "󰨚 Toggle AI Completion" : "󰨙 Toggle AI Completion"
--     return ai_completion_enabled and "󰨚 Toggle AI Completion" or "󰨙 Toggle AI Completion"
--   end,
-- })

-- local ai_completion_enabled = true
--
-- local function toggle_ai_completion()
--   ai_completion_enabled = not ai_completion_enabled
--
--   local virtualtext = require("minuet.virtualtext")
--
--   if ai_completion_enabled then
--     virtualtext.action.enable_auto_trigger()
--   else
--     virtualtext.action.disable_auto_trigger()
--   end
-- end
--
-- local function ai_completion_desc()
--   return ai_completion_enabled
--       and "AI Completion: ON"
--     or "AI Completion: OFF"
-- end
--
-- vim.keymap.set("n", "<leader>uo", toggle_ai_completion, {
--   desc = ai_completion_desc,
-- })

local wk = require("which-key")

local ai_completion_enabled = true

local function toggle_ai_completion()
  ai_completion_enabled = not ai_completion_enabled

  local virtualtext = require("minuet.virtualtext")

  if ai_completion_enabled then
    virtualtext.action.enable_auto_trigger()
  else
    virtualtext.action.disable_auto_trigger()
  end
end

wk.add({
  {
    "<leader>uo",
    toggle_ai_completion,
    desc = function()
      return ai_completion_enabled and "󰨚 Toggle AI Completion" or "󰨙 Toggle AI Completion"
    end,
  },
})
