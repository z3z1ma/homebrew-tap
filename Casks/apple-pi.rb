cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "678d4915013cca4fbc8068c4c96463fbe5b5939053d22f03259efa71fab512c8",
         intel: "20b7cf212a0cea3288ce811218e518abbda3954f5cbfff81c371b3eaf4765b59"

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
