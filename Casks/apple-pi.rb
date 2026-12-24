cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.3.3"
  sha256 arm:   "9cf22d6b7ee7ca7423f40761394a387babf6b14d8a73e8301c19dadb216bb510",
         intel: "f9d4757c55275766ba40d92e1b2b6612d38661a5dbf7baee06e9fc152593966f"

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
