local helper = require("gx.helper")

---@type GxHandler
local M = {
  -- only sheldon plugins.toml
  name = "sheldon",
  filetype = nil,
  filename = "plugins.toml",
}

-- navigate to sheldon github repository or gist url
function M.handle(mode, line, _)
  local github_pattern = "github%s*=%s*[\"']([%w-_.]+/[%w-_.]+)[\"']"
  local gist_pattern = "gist%s*=%s*[\"']([%w-_./]+)[\"']"
  local github = helper.find(line, mode, github_pattern)
  if github then
    return "https://github.com/" .. github
  end
  local gist = helper.find(line, mode, gist_pattern)
  if gist then
    return "https://gist.github.com/" .. gist
  end
end

return M
