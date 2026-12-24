local handler = require("gx.handlers.tpm")

describe("tpm_handler_does_work", function()
  it("plugin", function()
    assert.equals(
      "https://github.com/tmux-plugins/tpm",
      handler.handle("v", "set -g @plugin 'tmux-plugins/tpm'")
    )
    assert.equals(
      "https://github.com/tmux-plugins/tmux-sensible",
      handler.handle("v", 'set -g @plugin "tmux-plugins/tmux-sensible"')
    )
    assert.equals(
      "https://github.com/smart-splits-nvim/backend-tmux",
      handler.handle("v", "set-option -g @plugin 'smart-splits-nvim/backend-tmux'")
    )
  end)

  it("plugin with branch", function()
    assert.equals(
      "https://github.com/tmux-plugins/tmux-yank/tree/develop",
      handler.handle("v", "set -g @plugin 'tmux-plugins/tmux-yank#develop'")
    )
  end)

  it("ignores other options", function()
    assert.is_nil(handler.handle("v", "set -g @prefix_highlight_fg 'white'"))
    assert.is_nil(handler.handle("v", "run '~/.tmux/plugins/tpm/tpm'"))
  end)
end)
