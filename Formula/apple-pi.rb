class ApplePi < Formula
  desc "Local browser workspace for coding agents"
  homepage "https://github.com/z3z1ma/apple-pi"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-arm64.tar.gz"
      sha256 "9da886278a6e4e5086a0842ef5f59dec8f9a5c92c9a4163bf4fb85f55b3431eb"
    end
  end

  on_macos do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-x64.tar.gz"
      sha256 "d22a2615024b33ca0d7a3643dffbe154157290f87a37d595d9e61a620c31e295"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-arm64.tar.gz"
      sha256 "b8287709cdc094bf6ec05e48dd45f072a7b49ca0a14342008578dd9c9deb4326"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-x64.tar.gz"
      sha256 "64bf818ad5e1efdb50265abf63efc66373f02e7c61d1c8e1d22b02fef4d281f3"
    end
  end

  def install
    bin.install "apple-pi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/apple-pi --version").strip
  end
end
