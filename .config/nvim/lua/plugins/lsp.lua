return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        astro = {
          init_options = {
            typescript = {
              tsdk = vim.fn.stdpath("data")
                .. "/mason/packages/typescript-language-server/node_modules/typescript/lib",
            },
          },
        },
        svelte = {},
        ts_ls = {},
        tailwindcss = {},
        golangci_lint_ls = {},
        gopls = {
          settings = {
            gopls = {
              completeUnimported = true,
              usePlaceholders = true,
              analyses = {
                unusedparams = true,
              },
            },
          },
        },
      },
      setup = {
        gopls = function(_, opts)
          -- Fix LazyVim's semantic tokens workaround (nil crash)
          Snacks.util.lsp.on({ name = "gopls" }, function(_, client)
            if not client.server_capabilities.semanticTokensProvider then
              local semantic = client.config.capabilities
                and client.config.capabilities.textDocument
                and client.config.capabilities.textDocument.semanticTokens
              if semantic then
                client.server_capabilities.semanticTokensProvider = {
                  full = true,
                  legend = {
                    tokenTypes = semantic.tokenTypes,
                    tokenModifiers = semantic.tokenModifiers,
                  },
                  range = true,
                }
              end
            end
          end)
        end,
      },
    },
  },
}
