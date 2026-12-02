-- Palette adapted from Vespertine for Zed by Filipe Veronezi, inspired by Vesper by Rauno Freiberg.
-- https://github.com/filipeveronezi/vespertine/blob/main/LICENSE.md
vim.o.background = "light"
vim.o.termguicolors = true
vim.cmd.highlight("clear")
vim.g.colors_name = "vespertine"

local editor, panel, chrome = "#fffaf3", "#fbf4eb", "#f3eadf"
local border, selection = "#ded4c6", "#eaddcc"
local text, muted, comment = "#26221e", "#6e675f", "#8f877d"
local orange, type_orange, mint = "#a65220", "#b5662c", "#168a75"
local red, amber, blue, hint = "#c34d4d", "#b8732e", "#3f6f9f", "#5b6f83"

local groups = {
  Normal = { fg = text, bg = editor },
  NormalNC = { link = "Normal" },
  NormalFloat = { fg = text, bg = panel },
  FloatBorder = { fg = border, bg = panel },
  FloatTitle = { fg = orange, bg = panel, bold = true },
  WinSeparator = { fg = border, bg = editor },
  SignColumn = { fg = muted, bg = editor },
  LineNr = { fg = "#b8ad9f" },
  CursorLine = { bg = chrome },
  CursorLineNr = { fg = "#4c463f", bg = chrome },
  ColorColumn = { bg = chrome },
  Cursor = { fg = editor, bg = orange },
  Visual = { bg = selection },
  Search = { fg = text, bg = "#d6fced" },
  IncSearch = { fg = text, bg = "#ffe0c6" },
  CurSearch = { link = "IncSearch" },
  MatchParen = { fg = orange, bg = selection, bold = true },
  Folded = { fg = muted, bg = panel },
  NonText = { fg = "#b8ad9f" },
  Whitespace = { fg = "#d5c8ba" },
  Pmenu = { fg = text, bg = panel },
  PmenuSel = { fg = text, bg = selection },
  PmenuSbar = { bg = chrome },
  PmenuThumb = { bg = border },
  StatusLine = { fg = text, bg = chrome },
  StatusLineNC = { fg = muted, bg = panel },
  TabLine = { fg = muted, bg = panel },
  TabLineFill = { bg = panel },
  TabLineSel = { fg = orange, bg = editor },
  Directory = { fg = mint },
  Title = { fg = orange },
  Comment = { fg = comment },
  String = { fg = mint },
  Character = { link = "String" },
  Constant = { fg = orange },
  Number = { link = "Constant" },
  Boolean = { link = "Constant" },
  Float = { link = "Number" },
  Function = { fg = orange },
  Identifier = { fg = text },
  Statement = { fg = muted },
  Operator = { fg = muted },
  PreProc = { fg = muted },
  Type = { fg = type_orange },
  Special = { fg = orange },
  Delimiter = { fg = muted },
  Underlined = { fg = orange, underline = true },
  Todo = { fg = orange, bg = chrome, bold = true },
  Error = { fg = red },
  ErrorMsg = { fg = red },
  WarningMsg = { fg = orange },
  MoreMsg = { fg = mint },
  DiagnosticError = { fg = red },
  DiagnosticWarn = { fg = amber },
  DiagnosticInfo = { fg = blue },
  DiagnosticHint = { fg = hint },
  DiagnosticOk = { fg = mint },
  DiffAdd = { bg = "#e5faf5" },
  DiffChange = { bg = "#fff0e1" },
  DiffDelete = { fg = red, bg = "#ffe8e4" },
  DiffText = { bg = "#ffe0c6" },
  Added = { fg = mint },
  Changed = { fg = amber },
  Removed = { fg = red },
  ["@comment.documentation"] = { fg = "#746c63" },
  ["@variable"] = { link = "Identifier" },
  ["@variable.builtin"] = { link = "Statement" },
  ["@property"] = { link = "Identifier" },
  ["@constructor"] = { link = "Type" },
  ["@module"] = { link = "Identifier" },
  ["@keyword"] = { link = "Statement" },
  ["@string.escape"] = { link = "Statement" },
  ["@string.regexp"] = { fg = hint },
  ["@string.special"] = { fg = hint },
  ["@punctuation.special"] = { fg = red },
  ["@tag"] = { fg = orange },
  ["@tag.attribute"] = { fg = orange },
  ["@markup.link.url"] = { fg = mint, underline = true },
  ["@markup.raw"] = { link = "String" },
  ["@markup.strong"] = { fg = text, bold = true },
  ["@lsp.type.variable"] = { link = "Identifier" },
  ["@lsp.type.property"] = { link = "Identifier" },
  NeoTreeNormal = { fg = text, bg = panel },
  NeoTreeNormalNC = { link = "NeoTreeNormal" },
  NeoTreeCursorLine = { bg = selection },
  NeoTreeRootName = { fg = orange, bold = true },
  TelescopeNormal = { link = "NormalFloat" },
  TelescopeBorder = { link = "FloatBorder" },
  TelescopeTitle = { link = "FloatTitle" },
  TelescopeSelection = { link = "PmenuSel" },
  TelescopeMatching = { fg = orange, bold = true },
  MiniStarterHeader = { fg = orange },
  MiniStarterFooter = { fg = muted },
  MiniStarterSection = { fg = mint },
  MiniStarterCurrent = { fg = orange, bold = true },
}

for _, diagnostic in ipairs({
  { "Error", red },
  { "Warn", amber },
  { "Info", blue },
  { "Hint", hint },
  { "Ok", mint },
}) do
  groups["DiagnosticUnderline" .. diagnostic[1]] = { sp = diagnostic[2], undercurl = true }
end

for name, highlight in pairs(groups) do
  vim.api.nvim_set_hl(0, name, highlight)
end

local ansi = {
  text,
  red,
  mint,
  amber,
  blue,
  "#a45b87",
  mint,
  border,
  muted,
  "#e06565",
  "#1fa58d",
  "#cf8a3e",
  "#5d86bd",
  "#bd719d",
  "#1fa58d",
  editor,
}
for index, color in ipairs(ansi) do
  vim.g["terminal_color_" .. (index - 1)] = color
end

vim.g.terminal_color_background = editor
vim.g.terminal_color_foreground = text
