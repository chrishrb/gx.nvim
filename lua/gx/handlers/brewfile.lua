local helper = require("gx.helper")

---@type GxHandler
local M = {
  -- only Brewfile
  name = "brewfile",
  filetype = nil,
  filename = "Brewfile",
}

local function tap_url(user, repo)
  return "https://github.com/" .. user .. "/homebrew-" .. repo
end

-- navigate to Homebrew Formulae url
function M.handle(mode, line, _)
  local brew_pattern = 'brew ["]([^%s]*)["]'
  local cask_pattern = 'cask ["]([^%s]*)["]'
  local tap_pattern = 'tap ["]([^%s/"]+/[^%s/"]+)["]'
  local brew = helper.find(line, mode, brew_pattern)
  local cask = helper.find(line, mode, cask_pattern)
  local tap = helper.find(line, mode, tap_pattern)
  local formula = brew or cask
  if formula then
    local user, repo = formula:match("^([^/]+)/([^/]+)/[^/]+$")
    if user then
      return tap_url(user, repo)
    end
  end
  if brew then
    return "https://formulae.brew.sh/formula/" .. brew
  end
  if cask then
    return "https://formulae.brew.sh/cask/" .. cask
  end
  if tap then
    return tap_url(tap:match("^([^/]+)/(.+)$"))
  end
end

return M
