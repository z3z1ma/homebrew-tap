cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "6f2e1662adc40c2429d2a66b23db4ce9eca472a34d4b092cd75664431ceab269",
         intel: "d737cc45066ea29778302c17999fbfd34d2195001d25b78ac8b020981ed2e5e2"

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
