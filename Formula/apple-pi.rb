class ApplePi < Formula
  desc "Local browser workspace for coding agents"
  homepage "https://github.com/z3z1ma/apple-pi"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-arm64.tar.gz"
      sha256 "5fd250d1b64a46a6e8fd4adacd2c4f830b9e7b128f69a42eeb62f5f75d659fe4"
    end
  end

  on_macos do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-macos-x64.tar.gz"
      sha256 "fda4e7390448016ab13ea2294d2908cd9b2d0ef35da60bad227073dd187965ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-arm64.tar.gz"
      sha256 "d0c7a0c76b4c9263a30565344207d7d504e3350dc8e6de64b5c57ab1b31baf07"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/z3z1ma/apple-pi/releases/download/v#{version}/apple-pi-linux-x64.tar.gz"
      sha256 "6d00de72c7280260931d4731b2b244f488f7f142b0ffd59be8a8e7a5437abbab"
    end
  end

  def install
    bin.install "apple-pi"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/apple-pi --version").strip
  end
end
