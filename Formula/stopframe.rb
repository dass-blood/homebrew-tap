class Stopframe < Formula
  desc "Trap post-mortems, backtraces, and GDB pretty-printers for Blood"
  homepage "https://dass-blood.github.io/stopframe/"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.1/stopframe-0.1.1-macos-arm64.tar.gz"
      sha256 "da4182db1dc88d4892aecc51bf572ee0e45b87d4901f19e717b330a37c76fa86"
    else
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.1/stopframe-0.1.1-macos-x86_64.tar.gz"
      sha256 "a1e413f33ef1762a747cbcb01bfd8c04bd6ee997dc7912919c97c558b124c96f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.1/stopframe-0.1.1-linux-arm64.tar.gz"
      sha256 "e5f4f1e252b00597e2a4c6ca8e70b700d93216ce0aa2a8e4b928e1dfe97f14dc"
    else
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.1/stopframe-0.1.1-linux-x86_64.tar.gz"
      sha256 "c1de9b6de5e7f193843e2f0fe0604277e25210dd9bf19e9ceb2a46c83dd9ceba"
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
