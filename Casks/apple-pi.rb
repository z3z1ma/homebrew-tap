cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "92384e412d46b50cc915137b191356701b5f54f5b3fa64ff3862bb47539da160",
         intel: "41ce42977444c8da1ead363442b11e739e0ad2dba775f60597a0bcbdfe68ddc6"

  url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-desktop-macos-#{arch}.zip"
  name "Apple Pi"
  desc "Local workspace for coding agents"
  homepage "https://github.com/z3z1ma/apple-pi"

  app "Apple Pi.app"
  binary "#{appdir}/Apple Pi.app/Contents/MacOS/apple-pi"

  caveats <<~EOS
    Check the release notes for signing status. Gatekeeper may block unnotarized builds.
  EOS
end
