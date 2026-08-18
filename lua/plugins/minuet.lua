return {
  {
    "milanglacier/minuet-ai.nvim",
    config = function()
      require("minuet").setup({
        provider = "openai_fim_compatible",

        -- Small context is intentional for our first test.
        -- context_window = 768,
        -- context_window = 16000,
        -- context_ratio = 0.75,

        -- context_window = 4000, -- Baseline
        -- context_window = 2000, -- I don't know if got lucky, but it surely did really good in SQL
        -- context_window = 6000, -- I don't know what happened but it got `db_query` fn signature wrong. Thought the quality was pretty much the same
        -- context_window = 8000, -- SUPER BAD. Hallucinated most of the sql query and later got stuck in a loop (generates same thing over and over)
        -- context_window = 16000, -- Halucinating stuff but had more formatting and conventions to original codebase
        -- context_ratio = 0.75,

        -- context_window = 6000, -- Pretty meh, Got queries somewhat correct but still pretty bad
        -- context_window = 8000, -- Meh, wrong stuff and took more time for some completions (later ones)
        -- context_window = 2000, -- Pretty quick, but it mostly keeps on suggestions from exisiting code
        -- context_window = 4000, -- Bad. And got stuck in a loop later
        context_window = 16000, -- Good following of practices and convenstions already used. Quality was good (better than what I already saw)
        context_ratio = 0.50,

        -- Only request one completion.
        n_completions = 1,

        -- Give the local model enough time.
        -- request_timeout = 5,
        -- request_timeout = 20000,
        request_timeout = 5000,

        -- Don't spam Ollama while we're testing.
        -- throttle = 1000,
        -- debounce = 400,

        throttle = 300,
        debounce = 100,

        notify = "debug",

        enable_predicates = {
          function()
            -- If the toggle is false, this returns false.
            -- Minuet will self-terminate BEFORE spawning curl or system processes.
            return _G.ai_completion_enabled -- set from `keymaps.lua`
          end,
        },

        virtualtext = {
          auto_trigger_ft = {
            "typescript",
            "typescriptreact",
            "javascript",
            "javascriptreact",
            "php",
          },

          keymap = {
            accept = "<Tab>",
            accept_line = "<S-Tab>",
            next = "<A-n>",
            prev = "<A-p>",
            dismiss = "<Esc>",
          },
        },

        provider_options = {
          openai_fim_compatible = {
            name = "Ollama",
            -- api_key = "TERM",
            api_key = function()
              return "ollama"
            end,
            end_point = "http://localhost:11434/v1/completions",
            model = "qwen2.5-coder:1.5b",
            stream = true,
            -- stream = false,

            optional = {
              -- max_tokens = 56,
              -- max_tokens = 128,
              -- max_tokens = 48,
              -- max_tokens = 32,
              -- max_tokens = 24, -- good speed and quality also seems consistent (bad)
              -- max_tokens = 20, -- even better speed
              max_tokens = 16, -- even better speed

              -- top_p = 0.9,
              top_p = 0.8,

              temperature = 0.1,
              -- temperature = 0.2,

              -- keep_alive = -1,
            },

            transform = {
              function(data)
                data.body.keep_alive = -1
                return data
              end,
            },

            -- NOTE: Remove manual fill in the middle templating.
            -- Minuet doesn't need it for this specific ollama model
            -- template = {
            --   prompt = function(pref, suff)
            --     return "<|fim_prefix|>" .. pref .. "<|fim_suffix|>" .. suff .. "<|fim_middle|>"
            --   end,
            --   suffix = false,
            -- },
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
          -- "minuet", -- using ghost text, does not require blink autocomplete
        },

        providers = {
          minuet = {
            name = "minuet",
            module = "minuet.blink",
            async = true,
            timeout_ms = 5000,
            score_offset = 100,
          },
        },
      },

      completion = {
        trigger = {
          prefetch_on_insert = false,
        },
      },
    },

    -- opts = function(_, opts)
    --   opts.sources = opts.sources or {}
    --   opts.sources.default = opts.sources.default or {}
    --   opts.sources.providers = opts.sources.providers or {}
    --
    --   table.insert(opts.sources.default, "minuet")
    --
    --   opts.sources.providers.minuet = {
    --     name = "minuet",
    --     module = "minuet.blink",
    --   }
    --
    --   return opts
    -- end,

    -- opts = {
    --   keymap = {
    --     -- ["<A-y>"] = require("minuet").make_blink_map(),
    --     --
    --     -- ["<A-y>"] = {
    --     --   function(cmp)
    --     --     cmp.show({
    --     --       providers = { "minuet" },
    --     --     })
    --     --   end,
    --     -- },
    --   },
    --
    --   sources = {
    --     default = {
    --       "lsp",
    --       "path",
    --       "snippets",
    --       "buffer",
    --       "minuet",
    --     },
    --
    --     providers = {
    --       minuet = {
    --         name = "minuet",
    --         module = "minuet.blink",
    --         -- score_offset = 100,
    --
    --         async = true,
    --         timeout_ms = 5000,
    --         score_offest = 50,
    --       },
    --     },
    --   },
    --
    --   completion = {
    --     trigger = {
    --       prefetch_on_insert = false,
    --     },
    --   },
    -- },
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
