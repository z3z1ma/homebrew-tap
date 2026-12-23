cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "147b0daee4cca1e460dabfc0383119ca753f5ef2e74fdad6e77b748b07ff9c87",
         intel: "30c67fe852ea01a6c65efc416537dea36d772f73a97a6ff2b977abed28e9b2d1"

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
