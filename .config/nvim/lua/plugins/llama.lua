if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- Tab-autocomplete for coding works with:
--  `llama-server --fim-qwen-7b-default -ngl 99 --port 8012`
-- Note that for this to work you need to disable the following in community.lua:
--   { import = "astrocommunity.completion.blink-cmp" },
--   { import = "astrocommunity.completion.blink-copilot" },
-- Note also this is very taxing with the Qwen 7B model above, so prolly need a smaller model or tweak number of experts to load
return {
  "ggml-org/llama.vim",
  event = "InsertEnter",
  init = function()
    vim.g.llama_config = {
      endpoint_fim = "http://127.0.0.1:8012/infill",
      auto_fim = true,
      show_info = true, -- hides token/sec clutter on the current line
      keymap_fim_accept_full = "<Tab>",
      keymap_fim_accept_line = "<S-Tab>",
    }
  end,
}
