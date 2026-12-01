local colors = {
    -- Background
    background = "#081923",

    -- Primary text
    text       = "#d0b892",
    keyword_hi = "#e6d5c5",

    -- Syntax
    primitive  = "#d58853",
    string     = "#86c47b",
    comment    = "#71838a",
    type       = "#66D9EF",

    -- UI
    highlight  = "#142b35",
    selection  = "#1e526d",
    word_match = "#1a3039",
    line_fg    = "#526b75",
}


-- Reset highlights
vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "onecolor"

local set = vim.api.nvim_set_hl

-- Helper for applying highlights to multiple groups
local function set_groups(groups, opts)
    for _, group in ipairs(groups) do
        set(0, group, opts)
    end
end

-- =========================================================
-- UI
-- =========================================================

set_groups({
    "Normal",
    "NormalNC",
}, {
    fg = colors.text,
    bg = colors.background,
})

-- Cursor and line numbers
set(0, "CursorLine", {
    bg = colors.highlight,
})

-- Word references (LSP)
-- Subtle distinction from the cursor line.

set_groups({
    "LspReferenceText",
    "LspReferenceRead",
    "LspReferenceWrite",

    -- Common plugin highlight groups
    "CurrentWord",
    "CursorWord",
    "MiniCursorword",
    "MiniCursorwordCurrent",
}, {
    bg = colors.word_match,
})

set_groups({
    "LineNr",
    "LineNrAbove",
    "LineNrBelow",
}, {
    fg = colors.line_fg,
})

set(0, "CursorLineNr", {
    fg = colors.text,
})

-- General UI elements
set_groups({
    "SignColumn",
    "FoldColumn",
    "EndOfBuffer",
    "NonText",
}, {
    fg = colors.line_fg,
    bg = colors.background,
})

set_groups({
    "WinSeparator",
    "VertSplit",
}, {
    fg = colors.line_fg,
    bg = colors.background,
})

set(0, "ColorColumn", {
    bg = colors.highlight,
})

set(0, "Visual", {
    bg = colors.highlight,
})


-- Visual selection: prominent blue
set(0, "Visual", {
    fg = colors.keyword_hi,
    bg = colors.selection,
})

-- Matching brackets
set(0, "MatchParen", {
    fg = colors.keyword_hi,
    bg = colors.highlight,
})

-- Search
set(0, "Search", {
    fg = colors.keyword_hi,
    bg = colors.selection,
})

set(0, "IncSearch", {
    fg = colors.background,
    bg = colors.primitive,
})

-- Color column
set(0, "ColorColumn", {
    bg = colors.highlight,
})

-- Floating windows
set(0, "NormalFloat", {
    fg = colors.text,
    bg = colors.background,
})

set(0, "FloatBorder", {
    fg = colors.line_fg,
    bg = colors.background,
})

set(0, "FloatTitle", {
    fg = colors.keyword_hi,
    bg = colors.background,
})

-- Popup menus
set(0, "Pmenu", {
    fg = colors.text,
    bg = colors.highlight,
})

set(0, "PmenuSel", {
    fg = colors.keyword_hi,
    bg = colors.background,
})

-- Status line
set(0, "StatusLine", {
    fg = colors.text,
    bg = colors.highlight,
})

set(0, "StatusLineNC", {
    fg = colors.line_fg,
    bg = colors.background,
})

-- Tab line
set(0, "TabLine", {
    fg = colors.line_fg,
    bg = colors.background,
})

set(0, "TabLineSel", {
    fg = colors.keyword_hi,
    bg = colors.highlight,
})

set(0, "TabLineFill", {
    bg = colors.background,
})


-- =========================================================
-- SYNTAX
-- =========================================================

-- 1. Uniform Base
-- Most syntax elements use the same warm text color.

local uniform = {
    -- Traditional syntax
    "Identifier",
    "Function",
    "Statement",
    "Keyword",
    "Type",
    "Constant",
    "Operator",
    "PreProc",
    "Macro",
    "Typedef",
    "Special",

    -- Tree-sitter
    "@variable",
    "@parameter",
    "@field",
    "@property",
    "@function",
    "@function.call",
    "@function.method",
    "@function.builtin",
    "@method",
    "@constant",
    "@constant.builtin",
    "@module",
    "@namespace",
    "@operator",

    "@punctuation",
    "@punctuation.bracket",
    "@punctuation.delimiter",
    "@punctuation.special",

    "@tag",
    "@attribute",
    "@label",
}

set_groups(uniform, {
    fg = colors.text,
})


-- 2. Keywords

set_groups({
    "Keyword",
    "Statement",

    "@keyword",
    "@conditional",
    "@repeat",
    "@exception",
    "@include",
    "@keyword.function",
    "@keyword.operator",
}, {
    fg = colors.keyword_hi,
})


-- 3. Primitives

set_groups({
    "Number",
    "Boolean",
    "Float",

    "@number",
    "@boolean",
    "@null",
}, {
    fg = colors.primitive,
})


-- 4. Types

set_groups({
    "Type",

    "@type",
    "@type.builtin",
    "@constructor",
}, {
    fg = colors.type,
})


-- 5. Strings and Characters

set_groups({
    "String",
    "Character",

    "@string",
    "@character",
    "@string.escape",
    "@string.special",
    "@character.special",
}, {
    fg = colors.string,
})


-- 6. Comments

set_groups({
    "Comment",
    "@comment",
    "@comment.documentation",
}, {
    fg = colors.comment,
    italic = true,
})
