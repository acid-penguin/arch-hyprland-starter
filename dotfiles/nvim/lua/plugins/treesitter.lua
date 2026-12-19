
-- Treesitter configuration

vim.pack.add({
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter",
    },
})

-- Configure Treesitter
require("nvim-treesitter").setup({
    install_dir = vim.fn.stdpath("data") .. "/site",
})

-- Install our preferred language parsers
require("nvim-treesitter").install({
    "lua",
    "python",
    "bash",
    "json",
    "yaml",
    "toml",
    "markdown",
    "vim",
    "vimdoc",
})


-- Enable Treesitter highlighting
vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})
