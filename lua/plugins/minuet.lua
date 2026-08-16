return {
  {
    "milanglacier/minuet-ai.nvim",
    config = function()
      require("minuet").setup({
        provider = "openai_fim_compatible",

        -- Small context is intentional for our first test.
        context_window = 768,

        -- Only request one completion.
        n_completions = 1,

        -- Give the local model enough time.
        request_timeout = 5,

        -- Don't spam Ollama while we're testing.
        throttle = 1000,
        debounce = 400,

        notify = "debug",

        provider_options = {
          openai_fim_compatible = {
            name = "Ollama",
            api_key = "TERM",
            end_point = "http://localhost:11434/v1/completions",
            model = "qwen2.5-coder:1.5b",
            stream = true,

            template = {
              prompt = function(pref, suff)
                return "<|fim_prefix|>" .. pref .. "<|fim_suffix|>" .. suff .. "<|fim_middle|>"
              end,
              suffix = false,
            },
          },
        },
      })
    end,
  },

  {
    "saghen/blink.cmp",
    optional = true,

    opts = {
      keymap = {
        ["<A-y>"] = {
          function(cmp)
            cmp.show({
              providers = { "minuet" },
            })
          end,
        },
      },

      sources = {
        default = {
          "lsp",
          "path",
          "snippets",
          "buffer",
          "minuet",
        },

        providers = {
          minuet = {
            name = "minuet",
            module = "minuet.blink",
            score_offset = 100,
          },
        },
      },
    },
  },
}

-- return {
--   {
--     "milanglacier/minuet-ai.nvim",
--     dependencies = {
--       "nvim-lua/plenary.nvim",
--     },
--
--     config = function()
--       require("minuet").setup({
--         provider = "openai_fim_compatible",
--
--         provider_options = {
--           openai_fim_compatible = {
--             name = "Ollama",
--             api_key = "TERM",
--             end_point = "http://localhost:11434/v1/completions",
--             model = "qwen2.5-coder:1.5b",
--             stream = true,
--             template = {
--               prompt = function(pref, suff)
--                 return "<|fim_prefix|>" .. pref .. "<|fim_suffix|>" .. suff .. "<|fim_middle|>"
--               end,
--               suffix = false,
--             },
--           },
--         },
--       })
--     end,
--   },
-- }
