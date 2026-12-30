class Lookback < Formula
  desc "Verified compiler bug and advisory database across Blood releases"
  homepage "https://dass-blood.github.io/lookback/"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.0/lookback-0.1.0-macos-arm64.tar.gz"
      sha256 "5ce1b2b66446841e61ac3127be76c2c45a91eca0f6126c994b01307dae9063f0"
    else
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.0/lookback-0.1.0-macos-x86_64.tar.gz"
      sha256 "b34eaa4162588d96f2c1629894d4bbe01572f5ad224cb38b4bed638298c811af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.0/lookback-0.1.0-linux-arm64.tar.gz"
      sha256 "a0b8d0ba40b45010fb10001e6345813f6b21699ecf6ef98efb3aab44d695aa83"
    else
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.0/lookback-0.1.0-linux-x86_64.tar.gz"
      sha256 "1139ab1bdf529096c17474cd7d8ad0b88ccae7fc4ed0c3b51167dce30a00aaf7"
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
