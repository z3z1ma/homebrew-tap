cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "0825c646a37a7cf8db7c694e5b95b5cda4d83eb9ef32bd3a77d682fd93bee46a",
         intel: "b0538317a38f7d5beab09eefacefe6f26a1d0b73b105cc3f2a4256789d9a59c2"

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
