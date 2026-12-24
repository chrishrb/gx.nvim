local helper = require("gx.helper")

---@type GxHandler
local M = {
  -- only tmux config files
  name = "tpm",
  filetype = { "tmux" },
  filename = nil,
}

-- navigate to tmux plugin manager github url
function M.handle(mode, line, _)
  local pattern = "@plugin%s+[\"']([%w-_.]+/[%w-_.]+#?[%w-_./]*)[\"']"
  local plugin = helper.find(line, mode, pattern)
  if not plugin then
    return
  end

  local repo, branch = plugin:match("^([^#]+)#(.+)$")
  if repo then
    return "https://github.com/" .. repo .. "/tree/" .. branch
  end
  return "https://github.com/" .. plugin
end

return M
