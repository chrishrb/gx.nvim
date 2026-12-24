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

  it("go package", function()
    assert.equals(
      "https://pkg.go.dev/github.com/charmbracelet/glow",
      handler.handle("v", 'go "github.com/charmbracelet/glow"')
    )
    assert.equals(
      "https://pkg.go.dev/golang.org/x/tools/gopls",
      handler.handle("v", 'go "golang.org/x/tools/gopls@latest"')
    )
  end)

  it("go formula is not a go package", function()
    assert.equals("https://formulae.brew.sh/formula/go", handler.handle("v", 'brew "go"'))
  end)
end)
