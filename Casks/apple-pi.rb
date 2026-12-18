cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "a01cc8fbe42815ef6369cba53d08abadcd1e78c4f474e6e817b6a41ed6adfe18",
         intel: "bb52576f786c6c493b91764c0edff117c580ee9ff2439c693dcdf8b44371b020"

  url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-desktop-macos-#{arch}.zip"
  name "Apple Pi"
  desc "Local workspace for coding agents"
  homepage "https://github.com/z3z1ma/apple-pi"

  app "Apple Pi.app"
  binary "#{appdir}/Apple Pi.app/Contents/MacOS/apple-pi"

  caveats <<~EOS
    Check the release notes for signing status. Gatekeeper may block unsigned builds.
  EOS
end
