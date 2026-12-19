
-- TokyoNight colourscheme

vim.pack.add({
    "https://github.com/folke/tokyonight.nvim",
})

require("tokyonight").setup({
    style = "night",
    transparent = true,
    styles = {
        comments = { italic = true },
        keywords = { italic = false },
        functions = { bold = true },
    },
})

vim.cmd.colorscheme("tokyonight-night")
