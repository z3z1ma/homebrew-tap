cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "8554fd5020e3317acfeacc1a1feb71140e842695a25d743172f3942c9a1c59ed",
         intel: "2bea19592990048220d0ab0c6a5a5720bdbef11d8e430a68074ccc870434631a"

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
