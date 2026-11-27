cask "mcpsh" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.1"
  sha256 arm:   "f22162915873ae32cfad393b8f29beba5fd26dfdb05d348c703fdcd3ceef63f8",
         intel: "b0fe5c4facc02537a50a2568ee1730652991dae104378bca2d924194aaf402c9"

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
