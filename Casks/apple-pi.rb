cask "apple-pi" do
  arch arm: "arm64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "e007ce849dc73241bd9f6410fc8744cf6f2dbe666610d2764e455dc8859b9305",
         intel: "2cf4ecdcb3220db67c5adab9fcd3d148185fdc470705131e38747f3479908ccf"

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
