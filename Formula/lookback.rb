class Lookback < Formula
  desc "Verified compiler bug and advisory database across Blood releases"
  homepage "https://dass-blood.github.io/lookback/"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.1/lookback-0.1.1-macos-arm64.tar.gz"
      sha256 "010a21fb8acb27a355ec3fdaf4ee52f433420991b22cc65ab7dcdcbc05ea3892"
    else
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.1/lookback-0.1.1-macos-x86_64.tar.gz"
      sha256 "89bf46c15db4be602490e66a03e12d923f17e8f9127a50195dafb97b2537c322"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.1/lookback-0.1.1-linux-arm64.tar.gz"
      sha256 "68f49a90f2aa5779b1ff88dce3dab3a0711a6ed7b526b14bdea1e025927214c8"
    else
      url "https://github.com/dass-blood/lookback/releases/download/v0.1.1/lookback-0.1.1-linux-x86_64.tar.gz"
      sha256 "f4e4194bb2dbb9840b2a17c98e97651cae0847174fc134e10f5eb8400ae516e6"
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
