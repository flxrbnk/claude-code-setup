require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "pyright", "ruff" }
vim.lsp.enable(servers)
