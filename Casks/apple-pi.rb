cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.9.1"
  sha256 arm:   "12ec920388fb1fdf40eec08bf6a50766e07055fbb26a1113e890d731df80da5d",
         intel: "e22cbc585de0f07563f318f0ba4afa3689665f87b2eb15fdcf70aefa5459372a"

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
