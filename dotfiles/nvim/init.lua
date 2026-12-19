-- ==========================================
-- NEOVIM CONFIGURATION
-- ==========================================

-- 1. LOAD CONFIGURATION
-- ==========================================

-- Leader key
vim.g.mapleader = " "

-- Plugins
require("plugins.treesitter")
require("plugins.colorscheme")
require("plugins.lualine")
require("plugins.blink")
require("plugins.nvim-tree")

-- Plugin manager: vim.pack
vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
})

-- Telescope configuration
require("telescope").setup({
    defaults = {
        layout_strategy = "horizontal",
        layout_config = {
            width = 0.85,
            preview_width = 0.55,
        },
    },
})


-- ==========================================
-- 2. GENERAL OPTIONS
-- ==========================================

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

-- Indentation
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

-- Terminal colours
vim.opt.termguicolors = true

-- Colourscheme
-- vim.cmd.colorscheme("murphy")

-- Syntax Colourscheme
require("highlights")


-- ==========================================
-- 3. LSP CONFIGURATION
-- ==========================================

-- Your existing lua_ls configuration goes here.

-- Lua Language Server
vim.lsp.config("lua_ls", {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = {
        ".luarc.json",
        ".luarc.jsonc",
        ".git",
    },

    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },
            workspace = {
                checkThirdParty = false,
                library = vim.api.nvim_get_runtime_file("", true),
            },
            diagnostics = {
                disable = { "unused-function" },
                globals = { "vim" },
            },
            telemetry = {
                enable = false,
            },
        },
    },
})


vim.lsp.enable("lua_ls")


-- ==========================================
-- 4. KEYBINDINGS
-- ==========================================
local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files,
{ desc = "Find files" })

vim.keymap.set("n", "<leader>fg", builtin.live_grep,
{ desc = "Search inside files" })

vim.keymap.set("n", "<leader>fb", builtin.buffers,
{ desc = "Find open buffers" })

vim.keymap.set("n", "<leader>fh", builtin.help_tags,
{ desc = "Search help" })

-- LSP keybindings
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = { buffer = args.buf }

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    end,
})
