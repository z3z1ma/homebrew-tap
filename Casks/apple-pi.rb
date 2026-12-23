cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "6a839dbf6e3294fb2f67dae1d7ef230d91c9051e1f434ed240446bcb2e2e0047",
         intel: "7455262d9a7ca2b291634487845fefa0f403b6b3ad59a1b1a9a601fd02956069"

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
