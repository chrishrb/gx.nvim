local helper = require("gx.helper")

---@type GxHandler
local M = {
  -- only Brewfile
  name = "brewfile",
  filetype = nil,
  filename = "Brewfile",
}

-- navigate to Homebrew Formulae url
function M.handle(mode, line, _)
  local brew_pattern = 'brew ["]([^%s]*)["]'
  local cask_pattern = 'cask ["]([^%s]*)["]'
  local go_pattern = '^%s*go ["]([^%s"@]+)'
  local brew = helper.find(line, mode, brew_pattern)
  local cask = helper.find(line, mode, cask_pattern)
  local go = helper.find(line, mode, go_pattern)
  if brew then
    return "https://formulae.brew.sh/formula/" .. brew
  end
  if cask then
    return "https://formulae.brew.sh/cask/" .. cask
  end
  if go then
    return "https://pkg.go.dev/" .. go
  end
end

return M
