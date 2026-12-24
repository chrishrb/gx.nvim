local handler = require("gx.handlers.yazi")

describe("yazi_handler_does_work", function()
  it("single plugin repository", function()
    assert.equals(
      "https://github.com/dedukun/bookmarks.yazi",
      handler.handle("v", 'use = "dedukun/bookmarks"')
    )
    assert.equals(
      "https://github.com/Reledia/glow.yazi",
      handler.handle("v", "use = 'Reledia/glow'")
    )
  end)

  it("monorepo subdirectory", function()
    assert.equals(
      "https://github.com/yazi-rs/plugins/tree/HEAD/full-border.yazi",
      handler.handle("v", 'use = "yazi-rs/plugins:full-border"')
    )
    assert.equals(
      "https://github.com/yazi-rs/flavors/tree/HEAD/catppuccin-mocha.yazi",
      handler.handle("v", 'use = "yazi-rs/flavors:catppuccin-mocha"')
    )
  end)

  it("ignores other keys", function()
    assert.is_nil(handler.handle("v", 'rev = "9ef1254"'))
    assert.is_nil(handler.handle("v", 'hash = "92fbb5483657fa7976cdf4e0104e18e0"'))
  end)
end)
