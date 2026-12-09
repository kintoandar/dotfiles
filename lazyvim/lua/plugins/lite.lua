-- Lite profile for small servers: LazyVim's editing core without LSP, Mason,
-- formatters/linters or UI extras. On when LAZYVIM_PROFILE=lite or
-- ~/.config/lazyvim.profile says "lite" (written by xinfra's shell-env on the
-- servers). The laptop and the agent VM have neither, so they get the full
-- setup. Disabled plugins are never installed; lazy.nvim also drops them
-- from lazy-lock.json there (shell-env resets the file afterwards).
local function profile()
  if vim.env.LAZYVIM_PROFILE and vim.env.LAZYVIM_PROFILE ~= "" then
    return vim.env.LAZYVIM_PROFILE
  end
  local f = io.open(vim.fn.expand("~/.config/lazyvim.profile"), "r")
  if not f then
    return "full"
  end
  local p = vim.trim(f:read("*l") or "")
  f:close()
  return p ~= "" and p or "full"
end

if profile() ~= "lite" then
  return {}
end

local off = {
  -- LSP and the tools it would install.
  "neovim/nvim-lspconfig",
  "mason-org/mason.nvim",
  "mason-org/mason-lspconfig.nvim",
  "folke/lazydev.nvim",
  "b0o/SchemaStore.nvim",
  "linux-cultist/venv-selector.nvim",
  -- Formatters and linters (their binaries come from Mason).
  "stevearc/conform.nvim",
  "mfussenegger/nvim-lint",
  -- UI extras.
  "folke/noice.nvim",
  "MunifTanjim/nui.nvim",
  "akinsho/bufferline.nvim",
  "folke/trouble.nvim",
  "MagicDuck/grug-far.nvim",
  "folke/tokyonight.nvim",
  "iamcco/markdown-preview.nvim",
  "MeanderingProgrammer/render-markdown.nvim",
  "windwp/nvim-ts-autotag",
  "rafamadriz/friendly-snippets",
  "ThePrimeagen/vim-be-good",
}

local specs = {}
for _, name in ipairs(off) do
  table.insert(specs, { name, enabled = false })
end

-- Treesitter: Neovim's bundled parsers plus a few config languages; nothing
-- big to compile on a small host.
table.insert(specs, {
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    opts.ensure_installed = { "bash", "json", "yaml", "toml", "lua", "vim", "vimdoc", "markdown", "markdown_inline", "query", "c" }
  end,
})

return specs
