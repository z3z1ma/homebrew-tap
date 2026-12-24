class ApplePi < Formula
  desc "Local browser workspace for coding agents"
  homepage "https://github.com/z3z1ma/apple-pi"
  version "0.3.3"

  on_macos do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-arm64.tar.gz"
      sha256 "0cc5adf984daaccfeffdb8d0c3864bbb8b3a88d36d2af03aebf6d86c84bcea62"
    end
  end

  on_macos do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-x64.tar.gz"
      sha256 "c30535ad66a505a564f8c6c209090dec7473d6bd40b4cc378597da36a291f6db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-arm64.tar.gz"
      sha256 "662577ea8bce9f604378d70547c128237d4eba8f6307d147dbe8a7390ed4c369"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-x64.tar.gz"
      sha256 "da12ef13289cd596736f3dd10263633a6f225b893280be916073e1b86a64d1d5"
    end
  end

  def install
    bin.install "apple-pi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/apple-pi --version").strip
  end
end
