class Lookback < Formula
  desc "Verified compiler bug and advisory database across Blood releases"
  homepage "https://dass-blood.github.io/lookback/"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.2/lookback-0.1.2-macos-arm64.tar.gz"
      sha256 "da26d3f4a4e6b84cf8c7c47f75738b35bf9480471164178aec21356f5f9a0362"
    else
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.2/lookback-0.1.2-macos-x86_64.tar.gz"
      sha256 "15ba2541645e016db1ca7e70cc1617dabc7e86b53676be3028349df31465f3a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.2/lookback-0.1.2-linux-arm64.tar.gz"
      sha256 "fbf1b8a963fad43a4fe3b423a65105117c4e4faeeaa419946bf23b05489fac66"
    else
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.2/lookback-0.1.2-linux-x86_64.tar.gz"
      sha256 "7e32ca73743fab05f5514f64eabf85b6d541f3edd65978587bd4fb0c17daf431"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/lookback"
  end

  test do
    assert_match "lookback #{version}", shell_output("#{bin}/lookback --version")
  end
end
