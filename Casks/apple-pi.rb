cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "58d351484d25315e6a89e6ec81d59618821be1f96145723036f9aa4a39e400ac",
         intel: "efd0f0b760e14c6e4778522ab23e9c7f75ef1bd921c64e18d96fa3dfe791d057"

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
