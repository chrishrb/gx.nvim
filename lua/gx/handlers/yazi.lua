local helper = require("gx.helper")

---@type GxHandler
local M = {
  -- only yazi package.toml
  name = "yazi",
  filetype = nil,
  filename = "package.toml",
}

-- navigate to yazi plugin or flavor github url
function M.handle(mode, line, _)
  local pattern = "use%s*=%s*[\"']([%w-_.]+/[%w-_.]+:?[%w-_.]*)[\"']"
  local package = helper.find(line, mode, pattern)
  if not package then
    return
  end

  local repo, child = package:match("^([^:]+):(.+)$")
  if repo then
    return "https://github.com/" .. repo .. "/tree/HEAD/" .. child .. ".yazi"
  end
  return "https://github.com/" .. package .. ".yazi"
end

return M
