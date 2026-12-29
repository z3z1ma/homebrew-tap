cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "4c70678d625d36769f3a2821f65fbf691fc4f683669fb911b7684f13c27f4bc3",
         intel: "11c526794d901c5b24f547c75c74a0e6545c1512b578898cd76f27d7c047ec2c"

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
