cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "305161fe999eb942662a86135e4bd27ecbc691b431432f8f445fbe35d74a28d0",
         intel: "d78eebb398c709c4bf771603b6633057e6f1d92eb60903137584dcad6bda7a78"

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
