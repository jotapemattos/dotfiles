local M = {}
local state_file = vim.fn.stdpath("state") .. "/preferred-colorscheme"
local themes = {
  { name = "vesper", label = "Vesper (dark)", background = "dark" },
  { name = "vespertine", label = "Vespertine (light)", background = "light" },
}

local function apply(theme)
  if vim.o.background ~= theme.background then
    vim.g.colors_name = nil
    vim.o.background = theme.background
  end
  vim.cmd.colorscheme(theme.name)
end

function M.load()
  local ok, lines = pcall(vim.fn.readfile, state_file, "", 1)
  apply(ok and lines[1] == "vespertine" and themes[2] or themes[1])
end

function M.select()
  vim.ui.select(themes, {
    prompt = "Theme",
    format_item = function(theme)
      return theme.label .. (theme.name == vim.g.colors_name and "  ✓" or "")
    end,
  }, function(theme)
    if not theme then
      return
    end
    apply(theme)
    local ok, result = pcall(vim.fn.writefile, { theme.name }, state_file)
    if not ok or result ~= 0 then
      vim.notify("Could not save the theme preference.", vim.log.levels.WARN)
    end
  end)
end

return M
