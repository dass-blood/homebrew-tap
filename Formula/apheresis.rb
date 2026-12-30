class Apheresis < Formula
  desc "WIT bindings and WASI 0.2 Component Model toolchain for Blood"
  homepage "https://dass-blood.github.io/apheresis/"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/apheresis/releases/download/v0.1.1/apheresis-0.1.1-macos-arm64.tar.gz"
      sha256 "0e713661c4d146c0bf7f771f912cd4758f239178bc6bacd291fbbcc4c4f3f9d1"
    else
      url "https://github.com/dass-blood/apheresis/releases/download/v0.1.1/apheresis-0.1.1-macos-x86_64.tar.gz"
      sha256 "1eb5a2053e0ad0fe2cfb64b51426d879fda84a444e60691f747e902421682336"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/apheresis/releases/download/v0.1.1/apheresis-0.1.1-linux-arm64.tar.gz"
      sha256 "2af4620c0984942fda5e3e5bec08dae0031cbe184518310158fc91fb1344cc86"
    else
      url "https://github.com/dass-blood/apheresis/releases/download/v0.1.1/apheresis-0.1.1-linux-x86_64.tar.gz"
      sha256 "b5ac6b46820a8d2f20b90647e5be9a64914cfbbe8d1d258a29a7fb07f8f76912"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/apheresis"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/apheresis --version")
  end
end
