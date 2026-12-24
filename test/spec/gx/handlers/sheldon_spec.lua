local handler = require("gx.handlers.sheldon")

describe("sheldon_handler_does_work", function()
  it("github source", function()
    assert.equals(
      "https://github.com/zsh-users/zsh-autosuggestions",
      handler.handle("v", 'github = "zsh-users/zsh-autosuggestions"')
    )
    assert.equals(
      "https://github.com/Aloxaf/fzf-tab",
      handler.handle("v", "github = 'Aloxaf/fzf-tab'")
    )
  end)

  it("gist source", function()
    assert.equals(
      "https://gist.github.com/579d02802b1cc17baed07753d09f5009",
      handler.handle("v", 'gist = "579d02802b1cc17baed07753d09f5009"')
    )
    assert.equals(
      "https://gist.github.com/rossmacarthur/579d02802b1cc17baed07753d09f5009",
      handler.handle("v", 'gist = "rossmacarthur/579d02802b1cc17baed07753d09f5009"')
    )
  end)

  it("ignores other keys", function()
    assert.is_nil(handler.handle("v", 'use = ["{{ name }}.zsh"]'))
    assert.is_nil(handler.handle("v", 'branch = "main"'))
  end)
end)
