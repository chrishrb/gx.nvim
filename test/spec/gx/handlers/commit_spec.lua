local handler = require("gx.handlers.commit")
local stub = require("luassert.stub")
local handler_options = {
  git_remotes = { "upstream", "origin" },
}

describe("commit_handler_does_work", function()
  it("doesn't see a hash with < 7 characters", function()
    assert.is_nil(handler.handle("v", "1a2b3c", handler_options))
  end)

  it("does see a hash with 7 characters", function()
    assert.equals(
      "https://github.com/chrishrb/gx.nvim/commit/1a2b3c4",
      handler.handle("v", "1a2b3c4", handler_options)
    )
  end)

  it("does see a hash with 10 characters", function()
    assert.equals(
      "https://github.com/chrishrb/gx.nvim/commit/1a2b3c4d5f",
      handler.handle("v", "1a2b3c4d5f", handler_options)
    )
  end)

  it("does see a hash with 40 characters", function()
    local hash = "1a2b3c4d5f1a2b3c4d5f1a2b3c4d5f1a2b3c4d5f"
    assert.equals(
      "https://github.com/chrishrb/gx.nvim/commit/" .. hash,
      handler.handle("v", hash, handler_options)
    )
  end)

  it("doesn't see a hash with > 40 characters", function()
    assert.is_nil(handler.handle("v", "1a2b3c4d5f1a2b3c4d5f1a2b3c4d5f1a2b3c4d5fa", handler_options))
  end)

  it("doesn't see a hash inside an identifier or URL fragment", function()
    local line = "Summary: https://gitlab.example.com/group/project/-/merge_requests/1#note_6544233"
    assert.is_nil(handler.handle("v", line, handler_options))

    vim.api.nvim_buf_set_lines(0, 0, -1, false, { line })
    vim.api.nvim_win_set_cursor(0, { 1, #line - 1 })
    assert.is_nil(handler.handle("n", line, handler_options))
  end)

  it("doesn't see a hash after # in an issue reference", function()
    assert.is_nil(handler.handle("v", "Fixes #1234567", handler_options))
  end)

  it("sees a hash surrounded by punctuation", function()
    assert.equals(
      "https://github.com/chrishrb/gx.nvim/commit/1a2b3c4",
      handler.handle("v", "Fixed in (1a2b3c4).", handler_options)
    )
  end)

  it("uses /-/commit/ for GitLab remotes", function()
    local git = require("gx.git")
    local get_remote_url = stub(git, "get_remote_url")
    get_remote_url.returns("https://gitlab.example.com/group/project")

    assert.equals(
      "https://gitlab.example.com/group/project/-/commit/1a2b3c4",
      handler.handle("v", "1a2b3c4", handler_options)
    )

    get_remote_url:revert()
  end)
end)
