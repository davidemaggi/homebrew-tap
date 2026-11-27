cask "mcpsh" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.2"
  sha256 arm:   "c98f7e0b7a16118e9401592e04c1e1c6c1e67c97a1d403392954378427ee1c73",
         intel: "737a7cd60d04190e396dbf647f0a56fda0922c13594ac314424a06004cdaed04"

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
