cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.3.2"
  sha256 arm:   "1eabce6f99758157ac251d8f1de21e814e4106bc64e4147375e8f063ed36ca15",
         intel: "e3051e50020950bfe06956d16a90ca67673e8557c63a94d46a96fcec74417fc4"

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
