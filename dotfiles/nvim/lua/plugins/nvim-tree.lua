-- Nvim-tree file explorer

vim.pack.add({
    "https://github.com/nvim-tree/nvim-tree.lua",
})

require("nvim-tree").setup({
    view = {
        width = 35,
        side = "left",
    },

    renderer = {
        group_empty = true,
        icons = {
            show = {
                file = true,
                folder = true,
                folder_arrow = true,
                git = true,
            },
        },
    },

    filters = {
        dotfiles = false,
    },

    git = {
        enable = true,
    },
})

-- Keyboard shortcut
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>",
    { desc = "Toggle file explorer" })
