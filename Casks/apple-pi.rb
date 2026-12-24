cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.5.2"
  sha256 arm:   "40b0b51224fa5a17685c64742eae5c1969d7d5f70e4e0e574344c21802073d8c",
         intel: "8152fb1ee884b1e3edbf835ae4632aaffab9c9d51c161f5b3c0a415d499c91b9"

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
