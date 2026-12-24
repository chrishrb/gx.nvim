local handler = require("gx.handlers.brewfile")

describe("brewfile_handler_does_work", function()
  it("formula", function()
    assert.equals("https://formulae.brew.sh/formula/neovim", handler.handle("v", 'brew "neovim"'))
    assert.equals(
      "https://formulae.brew.sh/formula/postgresql@16",
      handler.handle("v", 'brew "postgresql@16", restart_service: :changed')
    )
  end)

  it("cask", function()
    assert.equals("https://formulae.brew.sh/cask/ghostty", handler.handle("v", 'cask "ghostty"'))
  end)

  it("mac app store app", function()
    assert.equals(
      "https://apps.apple.com/app/id497799835",
      handler.handle("v", 'mas "Xcode", id: 497799835')
    )
    assert.equals(
      "https://apps.apple.com/app/id1295203466",
      handler.handle("v", 'mas "Microsoft Remote Desktop", id:1295203466')
    )
  end)
end)
