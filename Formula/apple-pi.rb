class ApplePi < Formula
  desc "Local browser workspace for coding agents"
  homepage "https://github.com/z3z1ma/apple-pi"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-arm64.tar.gz"
      sha256 "6a9e97136ca45576536216eb13045f2796fa053cc223a06ae4344ff02ba589d3"
    end
  end

  on_macos do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-x64.tar.gz"
      sha256 "c783aa68324eb8db57024f11dd3b38e83a9730364c4d68afa4b99acd9c6f1038"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-arm64.tar.gz"
      sha256 "2bceb30a5b43a3989485236d788e4229ed852d83e5a6dbab1441d9528f32a1cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-x64.tar.gz"
      sha256 "63c898c3433d1c98096afb07f8ffdca5d3697c367c42ba24034b392db79b0d4b"
    end
  end

  def install
    bin.install "apple-pi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/apple-pi --version").strip
  end
end
