class Stopframe < Formula
  desc "Trap post-mortems, backtraces, and GDB pretty-printers for Blood"
  homepage "https://dass-blood.github.io/stopframe/"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.0/stopframe-0.1.0-macos-arm64.tar.gz"
      sha256 "341f8f99d87b97f271a0fa10356d2b2bed45d1213d3ef890b0a3fc8bc9968ec4"
    else
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.0/stopframe-0.1.0-macos-x86_64.tar.gz"
      sha256 "accaee1f3915be271a9659a9581c37d8d08da620a605a4f99e481a69f1d76c25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.0/stopframe-0.1.0-linux-arm64.tar.gz"
      sha256 "d5b3b032531f8750c550e88b1e7ffc080afd7b7dbaa7e829a74a884d33d6334c"
    else
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.0/stopframe-0.1.0-linux-x86_64.tar.gz"
      sha256 "603e4793fac98373a9f6232c132d6f814d1e629ba33adea1e93759ce38c9c255"
    end
  end

  depends_on "python@3.13"

  def install
    libexec.install Dir["*"]
    (bin/"stopframe").write_env_script libexec/"bin/stopframe", PATH: "#{Formula["python@3.13"].opt_bin}:$PATH"
  end

  test do
    assert_match "stopframe #{version}", shell_output("#{bin}/stopframe --version")
  end
end
