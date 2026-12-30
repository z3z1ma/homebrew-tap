class ApplePi < Formula
  desc "Local browser workspace for coding agents"
  homepage "https://github.com/z3z1ma/apple-pi"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-arm64.tar.gz"
      sha256 "46a3a5c1b81f3475706964a130e0634c84b405527db6635560a110e97fa3743b"
    end
  end

  on_macos do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-x64.tar.gz"
      sha256 "cdcbded0912f44842f6d45a791fca32cd258bbc23aea9095827fa51b185aad96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-arm64.tar.gz"
      sha256 "60b94e775d8602157124c0cff15299f658fc9ffe4f918693346f4bb88b9553ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-x64.tar.gz"
      sha256 "dbe74df1b4aac3cf750124990ebc34d7464c6c07d70f3feddc09169a0a3bebd1"
    end
  end

  def install
    bin.install "apple-pi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/apple-pi --version").strip
  end
end
