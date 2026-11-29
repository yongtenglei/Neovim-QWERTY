-- LSP Plugins
return {
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      { "mason-org/mason-lspconfig.nvim", opts = { automatic_enable = false } },
      { "WhoIsSethDaniel/mason-tool-installer.nvim" },
      {
        "j-hui/fidget.nvim",
        opts = { notification = { window = { avoid = { "NvimTree" } } } },
      },
      { "ray-x/lsp_signature.nvim" },
      { "saghen/blink.cmp" },
    },
    config = function()
      require("lsp_signature").setup({
        --hint_prefix = "🐼 ",
        --hint_prefix = "🐧 ",
        --hint_prefix = "🦔 ",
        hint_prefix = "🦫 ",
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
        callback = function(event)
          -- Disable the default keybinds
          for _, bind in ipairs({ "grn", "gra", "gri", "grr" }) do
            pcall(vim.keymap.del, "n", bind)
          end

          local map = function(keys, func, desc, mode)
            mode = mode or "n"
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
          end

          map("B", function()
            vim.lsp.buf.hover({
              border = "rounded",
              max_height = math.floor(vim.o.lines * 0.3),
              max_width = math.floor(vim.o.columns * 0.4),
            })
          end, "Documentation")
          map("<space>E", vim.diagnostic.open_float, "Diaglostic Float Window")
          map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
          map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction", { "n", "x" })

          map("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
          map("gi", require("telescope.builtin").lsp_implementations, "Goto [I]mplementation")
          map("gr", require("telescope.builtin").lsp_references, "Goto [R]eferences")
          map("gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")
          map("gt", require("telescope.builtin").lsp_type_definitions, "[G]oto [T]ype Definition")

          map("gO", require("telescope.builtin").lsp_document_symbols, "Open Document Symbols")
          map("gW", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Open Workspace Symbols")

          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if not client then
            return
          end

          -- Hand formatting stuff to conform.nvim
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false

          --- Disable semantic tokens
          if client.server_capabilities.semanticTokensProvider then
            client.server_capabilities.semanticTokensProvider = nil
          end

          if client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
            local highlight_augroup = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })

            vim.api.nvim_create_autocmd("LspDetach", {
              group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds({ group = "lsp-highlight", buffer = event2.buf })
              end,
            })
          end

          if client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
            --- Inlay hint
            vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })

            map("<leader>th", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }), { bufnr = event.buf })
            end, "[T]oggle Inlay [H]ints")
          end
        end,
      })

      vim.diagnostic.config({
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
        underline = { severity = vim.diagnostic.severity.ERROR },
        update_in_insert = false,
        signs = vim.g.have_nerd_font and {
          text = {
            -- [vim.diagnostic.severity.ERROR] = "󰅚 ",
            -- [vim.diagnostic.severity.WARN] = "󰀪 ",
            -- [vim.diagnostic.severity.INFO] = "󰋽 ",
            -- [vim.diagnostic.severity.HINT] = "󰌶 ",

            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN] = "",
            [vim.diagnostic.severity.HINT] = "",
            -- [vim.diagnostic.severity.HINT] = "",
            [vim.diagnostic.severity.INFO] = "",
          },
        } or {},
        virtual_text = {
          source = "if_many",
          spacing = 2,
          format = function(diagnostic)
            local diagnostic_message = {
              [vim.diagnostic.severity.ERROR] = diagnostic.message,
              [vim.diagnostic.severity.WARN] = diagnostic.message,
              [vim.diagnostic.severity.INFO] = diagnostic.message,
              [vim.diagnostic.severity.HINT] = diagnostic.message,
            }
            return diagnostic_message[diagnostic.severity]
          end,
        },
      })

      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local servers = {
        clangd = {},
        basedpyright = {},
        ruff = {},
        rust_analyzer = {},
        elp = {},
        lua_ls = {},
        bashls = {},
        vimls = {},
        cmake = {},
        cssls = {},
        docker_compose_language_service = {},
        dockerls = {},
        gopls = {},
        golangci_lint_ls = {},
        html = {},
        jsonls = {},
        sqlls = {},
        yamlls = {},
        quick_lint_js = {},
        texlab = {},
      }

      -- Neovim's native LSP config: defaults for every server, then per-server
      -- overrides layered on top of nvim-lspconfig's `lsp/` configs.
      vim.lsp.config("*", { capabilities = capabilities })
      for name, server in pairs(servers) do
        vim.lsp.config(name, server)
      end

      local ensure_installed = {
        -- lsp servers (mason package names)
        "clangd",
        "basedpyright",
        "ruff",
        "rust-analyzer",
        "elp",
        "lua-language-server",
        "cmake-language-server",
        "css-lsp",
        "docker-compose-language-service",
        "dockerfile-language-server",
        "gopls",
        "golangci-lint-langserver",
        "html-lsp",
        "json-lsp",
        "sqlls",
        "yaml-language-server",
        "quick-lint-js",
        "texlab",

        -- vim
        "vim-language-server",
        "stylua",
        "luacheck",

        -- golang
        "golangci-lint",
        "gofumpt",
        "gomodifytags",
        "gotests",
        "goimports",
        "golines",
        "impl",

        -- python
        "black",
        "pylint",
        "isort",
        "mypy",
        "bandit",
        "debugpy",

        -- bash
        "bash-language-server",
        "shellcheck",
        "shfmt",

        -- sql
        "sql-formatter",

        -- yaml / json
        "yamlfmt",
        "jq",

        -- markdown
        "mdformat",
        "markdownlint",

        -- docker
        "hadolint",
      }
      require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

      vim.lsp.enable(vim.tbl_keys(servers))
    end,
  },
}
