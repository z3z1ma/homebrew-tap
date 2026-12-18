cask "apple-pi" do
  version "0.2.0"
  sha256 "4e3fb8a9a61666dae549a1a38ed5a59d0aacbb9cdea9286e75f3aa185eeff31b"

  url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-desktop-macos-arm64.zip"
  name "Apple Pi"
  desc "Local workspace for coding agents"
  homepage "https://github.com/z3z1ma/apple-pi"

  depends_on arch: :arm64

  app "Apple Pi.app"
  binary "#{appdir}/Apple Pi.app/Contents/MacOS/apple-pi"

  caveats <<~EOS
    Check the release notes for signing status. Gatekeeper may block unsigned builds.
  EOS
end
