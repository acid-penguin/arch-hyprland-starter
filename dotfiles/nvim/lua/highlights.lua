-- Monokai-inspired Lua syntax highlighting
-- Catppuccin Mocha remains the main theme

local highlights = {
    -- Keywords
    ["@keyword.lua"] = "#f92672",
    ["@keyword.function.lua"] = "#66d9ef",
    ["@keyword.conditional.lua"] = "#f92672",
    ["@keyword.return.lua"] = "#ffdf00",

    -- Operators
    ["@operator.lua"] = "#f92672",

    -- Values
    ["@number.lua"] = "#ae81ff",
    ["@number.float.lua"] = "#ae81ff",
    ["@constant.builtin.lua"] = "#ae81ff",
    ["@boolean.lua"] = "#ae81ff",
    ["@string.lua"] = "#e6db74",

    -- Functions
    ["@function.lua"] = "#a6e22e",
    ["@lsp.type.function.lua"] = "#66d9ef",
    ["@lsp.typemod.function.declaration.lua"] = "#a6e22e",

    -- Parameters
    ["@lsp.type.parameter.lua"] = "#f8f8f2",
    ["@lsp.typemod.parameter.declaration.lua"] = "#fd971f",
}

local function apply_highlights()
    for group, color in pairs(highlights) do
        vim.api.nvim_set_hl(0, group, {
            fg = color,
            bold = group == "@keyword.return.lua",
        })
    end
end

-- Reapply whenever the colour scheme changes
vim.api.nvim_create_autocmd("ColorScheme", {
    callback = apply_highlights,
})

apply_highlights()
