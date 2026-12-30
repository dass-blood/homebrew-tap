class Apheresis < Formula
  desc "WIT bindings and WASI 0.2 Component Model toolchain for Blood"
  homepage "https://dass-blood.github.io/apheresis/"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/apheresis/releases/download/v0.1.2/apheresis-0.1.2-macos-arm64.tar.gz"
      sha256 "d766197c0e1405234a6f9bec9b2fe5608f02f8de40779973235e7836599d692d"
    else
      url "https://github.com/dass-blood/apheresis/releases/download/v0.1.2/apheresis-0.1.2-macos-x86_64.tar.gz"
      sha256 "6db19b4a93779db36e1d68e17ee9efe4c8e557093b7ab82075e42aa30c6365ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/apheresis/releases/download/v0.1.2/apheresis-0.1.2-linux-arm64.tar.gz"
      sha256 "624be1a33f59dac7f7666f4896365ad1c6766ccdba67ba8c941ff20e5410a34f"
    else
      url "https://github.com/dass-blood/apheresis/releases/download/v0.1.2/apheresis-0.1.2-linux-x86_64.tar.gz"
      sha256 "9078a0951c4ba5c779c562b4d4ddf9185e471b18ba569b7d58b7b7a425a6976c"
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
