cask "mcpsh" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.3"
  sha256 arm:   "0d34d9a335a5d9ab0ec5a63a786d43f4add7bb0eeeac765cbf83f263d4d933c1",
         intel: "7ce0352a62498a7a26ea25c11fc0779561c9d2714f249ee3f4c52aea55e6b019"

  url "https://github.com/davidemaggi/mcpsh/releases/download/v#{version}/mcpsh_#{version}_darwin_#{arch}.tar.gz"
  name "mcpsh"
  desc "Use any MCP server from the shell"
  homepage "https://github.com/davidemaggi/mcpsh"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "mcpsh"

  # Not notarized by Apple: without this, macOS refuses to run it the first time
  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/mcpsh"]
  end

  zap trash: [
    "~/.cache/mcpsh",
    "~/.config/mcpsh",
    "~/.local/state/mcpsh",
  ]
end
