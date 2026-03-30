return {
  {
    "pmizio/typescript-tools.nvim",
    ft = {
      "javascript",
      "javascriptreact",
      "javascript.jsx",
      "typescript",
      "typescriptreact",
      "typescript.tsx",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      settings = {
        separate_diagnostic_server = true,
        publish_diagnostic_on = "insert_leave",
        expose_as_code_action = "all",
        tsserver_file_preferences = {
          includeInlayParameterNameHints = "all",
          includeInlayParameterNameHintsWhenArgumentMatchesName = true,
          includeInlayFunctionParameterTypeHints = true,
          includeInlayVariableTypeHints = false,
          includeInlayPropertyDeclarationTypeHints = true,
          includeInlayFunctionLikeReturnTypeHints = true,
          includeInlayEnumMemberValueHints = true,
        },
        tsserver_format_options = {
          semicolons = "insert",
        },
      },
      on_attach = function(_, bufnr)
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
        end

        map("<leader>co", "<cmd>TSToolsOrganizeImports<cr>", "TS organize imports")
        map("<leader>cR", "<cmd>TSToolsRenameFile<cr>", "TS rename file")
        map("<leader>cu", "<cmd>TSToolsRemoveUnusedImports<cr>", "TS remove unused imports")
        map("<leader>cS", "<cmd>TSToolsSortImports<cr>", "TS sort imports")
        map("gD", vim.lsp.buf.declaration, "Goto declaration")
        map("gd", vim.lsp.buf.definition, "Goto definition")
        map("gr", vim.lsp.buf.references, "References")
        map("gi", vim.lsp.buf.implementation, "Implementations")
        map("K", vim.lsp.buf.hover, "Hover")
      end,
    },
  },

  {
    "mfussenegger/nvim-lint",
    ft = {
      "javascript",
      "javascriptreact",
      "javascript.jsx",
      "typescript",
      "typescriptreact",
      "typescript.tsx",
    },
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        javascript = { "eslint" },
        javascriptreact = { "eslint" },
        ["javascript.jsx"] = { "eslint" },
        typescript = { "eslint" },
        typescriptreact = { "eslint" },
        ["typescript.tsx"] = { "eslint" },
      }

      local group = vim.api.nvim_create_augroup("ts_eslint_lint", { clear = true })

      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        group = group,
        callback = function(args)
          local ok, parser = pcall(vim.treesitter.get_parser, args.buf)
          if ok and parser then
            lint.try_lint()
          else
            vim.schedule(lint.try_lint)
          end
        end,
      })

      vim.keymap.set("n", "<leader>ll", function()
        lint.try_lint()
      end, { silent = true, desc = "Lint current file" })
    end,
  },

  {
    "dmmulroy/tsc.nvim",
    ft = {
      "javascript",
      "javascriptreact",
      "javascript.jsx",
      "typescript",
      "typescriptreact",
      "typescript.tsx",
    },
    opts = {
      auto_open_qflist = true,
      auto_close_qflist = false,
      auto_focus_qflist = false,
      auto_start_watch_mode = false,
      bin_path = "yarn",
      flags = {
        "run",
        "-s",
        "typecheck",
        "--pretty",
        "false",
      },
    },
    keys = {
      { "<leader>tt", "<cmd>TSC<cr>", desc = "Typecheck project" },
      { "<leader>tw", "<cmd>TSCWatch<cr>", desc = "Typecheck watch" },
      { "<leader>to", "<cmd>TSCOpen<cr>", desc = "Open typecheck list" },
      { "<leader>tc", "<cmd>TSCClose<cr>", desc = "Close typecheck list" },
      { "<leader>ts", "<cmd>TSCStop<cr>", desc = "Stop typecheck" },
    },
  },

  {
    "rachartier/tiny-code-action.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim" },
      {
        "folke/snacks.nvim",
        opts = {
          terminal = {},
        },
      },
    },
    event = "LspAttach",
    opts = {
      picker = "buffer",
    },
    keys = {
      {
        "<leader>ca",
        function()
          require("tiny-code-action").code_action()
        end,
        mode = { "n", "x" },
        desc = "Code actions",
      },
    },
  },

  {
    "folke/trouble.nvim",
    cmd = { "Trouble" },
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix" },
      { "<leader>xr", "<cmd>Trouble lsp_references toggle<cr>", desc = "References" },
    },
  },
}
