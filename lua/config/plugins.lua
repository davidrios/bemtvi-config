btv.plugins({
  {
    "bemtvi/bemtvi-editorconfig",
    desc = "Load .editorconfig settings",
    config = function()
      require("bemtvi-editorconfig").setup()
    end
  },
  {
    "bemtvi/bemtvi-keys-helper",
    desc = "Popup of available keybindings as you type",
    config = function()
      require("bemtvi-keys-helper").setup({
        spec = {
          {'<leader>b', group = 'Buffer'},
          {'<leader>k', group = 'Dock'},
          {'<leader>q', group = 'Quit'},
          {'<leader>u', group = 'Utilities'},
          {'<leader>s', group = 'Search/Replace'},
          {'<leader>f', group = 'Find files/buffers/etc'},
          {'<leader>c', group = 'Code'},
          {'<leader>d', group = 'Debug'},
          {'<leader>l', group = 'LSP'},
        }
      })
    end
  },
  {
    "bemtvi/bemtvi-tree",
    desc = "File explorer sidebar",
    cmd = { "Tree", "TreeReveal" },
    keys = { "<leader>e" },
    config = function()
      require("bemtvi-tree").setup()
    end
  },
  {
    "bemtvi/bemtvi-lspconfig",
    desc = "Quickstart configs for the built-in LSP client",
    config = function()
      require("bemtvi-lspconfig").setup()
    end
  },
  {
    "bemtvi/bemtvi-efmls-configs",
    desc = "Quickstart configs for the efm-langserver",
    config = function()
      require("bemtvi-efmls-configs").setup()
    end
  },
  {
    "bemtvi/bemtvi-line",
    desc = "Configurable statusline",
    config = function()
      require("bemtvi-line").setup({
        sections = {
          lualine_b = { "diff", "diagnostics" },
        },
      })
    end
  },
  {
    "bemtvi/bemtvi-workspaces",
    desc = "Tools to make working with project dirs easier",
    config = function()
      require("bemtvi-workspaces").setup()
    end
  },
  {
    "bemtvi/bemtvi-dap",
    desc = "Debugger front end — breakpoints, stepping, REPL (<F5>, <leader>db)",
    cmd = { "DapContinue", "DapToggleBreakpoint" },
    keys = { "<F5>", "<leader>db" },
    config = function()
      require("bemtvi-dap").setup({})
    end
  },
  {
    "bemtvi/bemtvi-markdown-preview",
    desc = "Markdown previews server",
    cmd = { "MarkdownPreview" },
    config = function()
      require("bemtvi-markdown-preview").setup()
    end
  },
  {
    "bemtvi/bemtvi-md-table",
    desc = "Format markdown tables",
    config = function()
      require("bemtvi-md-table").setup()
    end
  },
  {
    "bemtvi/bemtvi-snippets",
    desc = "Snippet collection loader and engine",
    config = function()
      require("bemtvi-snippets").setup()
    end,
    deps = { "rafamadriz/friendly-snippets" },
  },
  {
    "bemtvi/bemtvi-git",
    desc = "Git tools",
    config = function()
      require("bemtvi-git").setup({ keymaps = true })
    end,
  },
})
