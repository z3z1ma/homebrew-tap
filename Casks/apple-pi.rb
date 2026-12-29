cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.9.2"
  sha256 arm:   "fb083644630c4d30202ae0b5138381d2d304886840535d867916ffa3d8a685a9",
         intel: "878d75fbcaf19de636b56006b4144e724af4702dd0f43ac69dc8607bee3ee99f"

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
