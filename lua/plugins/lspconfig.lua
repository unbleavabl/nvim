-- https://www.lazyvim.org/extras/lang/typescript#nvim-lspconfig
-- https://www.lazyvim.org/configuration/recipes#add-eslint-and-use-it-for-formatting
return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false },
    servers = {
      eslint = {},
      vtsls = {
        settings = {
          typescript = {
            preferences = {
              autoImportFileExcludePatterns = {
                "@radix-ui/**",
                "radix-ui/**",
                "react-day-picker/**",
              },
              includeCompletionsForModuleExports = true,
              includeCompletionsForImportStatements = true,
              importModuleSpecifier = "non-relative",
            },
          },
        },
      },
    },
    setup = {
      eslint = function()
        require("lazyvim.util").lsp.on_attach(function(client)
          if client.name == "eslint" then
            client.server_capabilities.documentFormattingProvider = true
          elseif client.name == "tsserver" then
            client.server_capabilities.documentFormattingProvider = false
          end
        end)
      end,
    },
  },
}
