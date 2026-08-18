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
-- Toggle AI virtualtext (AI virtualtext completion)
local ai_virtualtext_enabled = true

Snacks.toggle
  .new({
    name = "AI virtualtext toggle",

    get = function()
      return ai_virtualtext_enabled
    end,

    set = function(value)
      ai_virtualtext_enabled = value

      local virtualtext = require("minuet.virtualtext")

      if value then
        virtualtext.action.enable_auto_trigger()
      else
        virtualtext.action.disable_auto_trigger()
      end
    end,
  })
  :map("<leader>uo")

_G.ai_completion_enabled = true -- used by `minuet.lua`
Snacks.toggle
  .new({
    name = "AI Completion toggle",

    get = function()
      return _G.ai_completion_enabled
    end,

    set = function(value)
      _G.ai_completion_enabled = value

      if value then
        -- 1. Unfreeze and globally enable auto-triggers
        -- vim.cmd("Minuet virtualtext enable")
        -- vim.cmd("Minuet blink enable")
        Snacks.notify.info("Minuet Auto-Triggers Restored", { title = "Minuet AI" })
      else
        -- 1. Force-terminate existing buffer jobs and hooks immediately
        -- vim.cmd("Minuet virtualtext disable")
        -- vim.cmd("Minuet blink disable")
        -- Force-clear any current residual virtual text hanging out in your active buffer
        pcall(vim.cmd, "Minuet virtualtext disable")
        Snacks.notify.warn("Minuet Auto-Triggers Blocked (0% CPU)", { title = "Minuet AI" })
      end
    end,

    -- set = function(value)
    --   ai_completion_enabled = value
    --   local config = require("minuet.config")
    --
    --   if value then
    --     -- 1. Restore global auto-trigger settings
    --     config.default_config.blink.enable_auto_complete = true
    --     config.default_config.lsp.completion.enable_auto_trigger = true
    --     config.default_config.lsp.inline_completion.enable_auto_trigger = true
    --     config.default_config.virtualtext.enable = true
    --
    --     -- 2. Broadcast active state globally across buffers
    --     vim.cmd("Minuet virtualtext enable")
    --     vim.cmd("Minuet blink enable")
    --   else
    --     -- 1. KILL CONFIGURATION FLAGS: Absolute zero background activity
    --     config.default_config.blink.enable_auto_complete = false
    --     config.default_config.lsp.completion.enable_auto_trigger = false
    --     config.default_config.lsp.inline_completion.enable_auto_trigger = false
    --     config.default_config.virtualtext.enable = false
    --
    --     -- 2. Force terminate running hooks immediately
    --     vim.cmd("Minuet virtualtext disable")
    --     vim.cmd("Minuet blink disable")
    --   end
    -- end,

    -- set = function(value)
    --   ai_completion_enabled = value
    --   local config = require("minuet.config")
    --
    --   if value then
    --     -- 1. Restore global auto-trigger settings
    --     config.options.lsp.completion.enable_auto_trigger = true
    --     config.options.lsp.inline_completion.enable_auto_trigger = true
    --     config.options.virtualtext.enable = true
    --
    --     -- 2. Broadcast active state globally across buffers
    --     vim.cmd("Minuet virtualtext enable")
    --     -- vim.cmd("Minuet cmp enable") -- Swap to "Minuet blink enable" if on blink.cmp
    --     vim.cmd("Minuet blink enable")
    --   else
    --     -- 1. Kill global background job parameters completely
    --     config.options.lsp.completion.enable_auto_trigger = false
    --     config.options.lsp.inline_completion.enable_auto_trigger = false
    --     config.options.virtualtext.enable = false
    --
    --     -- 2. Force terminate running hooks immediately
    --     vim.cmd("Minuet virtualtext disable")
    --     -- vim.cmd("Minuet cmp disable") -- Swap to "Minuet blink disable" if on blink.cmp
    --     vim.cmd("Minuet blink disable")
    --   end
    -- end,
  })
  :map("<leader>uO")

-- Add this predicate block to your main minuet setup function:
require("minuet").setup({
  -- ... your other minuet settings ...

  enable_predicates = {
    function()
      -- If the toggle is set to false, this immediately yields false.
      -- Minuet will cleanly abort before spawning ANY background loops, jobs, or curl processes.
      return ai_completion_enabled
    end,
  },
})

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

-- local wk = require("which-key")
--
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
-- wk.add({
--   {
--     "<leader>uo",
--     toggle_ai_completion,
--     desc = function()
--       return ai_completion_enabled and "󰨚 Toggle AI Completion" or "󰨙 Toggle AI Completion"
--     end,
--   },
-- })
