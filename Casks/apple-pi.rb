cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "6973bffa403d38873811aeb77d7e1fdb8037ca8fb9032b5db19df14db6a7c6c1",
         intel: "b70bd9b4e989aa5357733c24d0c734141dd1c40eac237b1bd459d7dd2f66fbda"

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
