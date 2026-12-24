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

  it("tap", function()
    assert.equals(
      "https://github.com/charmbracelet/homebrew-tap",
      handler.handle("v", 'tap "charmbracelet/tap"')
    )
    assert.equals(
      "https://github.com/koekeishiya/homebrew-formulae",
      handler.handle(
        "v",
        'tap "koekeishiya/formulae", "https://github.com/koekeishiya/homebrew-formulae"'
      )
    )
  end)

  it("formula and cask from a tap", function()
    assert.equals(
      "https://github.com/koekeishiya/homebrew-formulae",
      handler.handle("v", 'brew "koekeishiya/formulae/yabai"')
    )
    assert.equals(
      "https://github.com/homebrew-zathura/homebrew-zathura",
      handler.handle("v", 'brew "homebrew-zathura/zathura/zathura"')
    )
    assert.equals(
      "https://github.com/nikitabobko/homebrew-tap",
      handler.handle("v", 'cask "nikitabobko/tap/aerospace"')
    )
  end)
end)
