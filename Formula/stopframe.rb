class Stopframe < Formula
  desc "Trap post-mortems, backtraces, and GDB pretty-printers for Blood"
  homepage "https://dass-blood.github.io/stopframe/"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.2/stopframe-0.1.2-macos-arm64.tar.gz"
      sha256 "3ac7c6bdd1c832eb125dcd49804c9d254a8d50601af68d9776e5bc5be1e289f6"
    else
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.2/stopframe-0.1.2-macos-x86_64.tar.gz"
      sha256 "ec3ddb8d5e1e7302bccfcc906e9abf425c7da5d450929ba7403315f41ec0c97b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.2/stopframe-0.1.2-linux-arm64.tar.gz"
      sha256 "a3c8a5a7ff06120214f38fd7bd368356e730f599433b7884ae07fb5353f143c9"
    else
      url "https://github.com/dass-blood/stopframe/releases/download/v0.1.2/stopframe-0.1.2-linux-x86_64.tar.gz"
      sha256 "d3b9ee16cf0ed2991946bae022479ed852fb273c7b62ea1a7944df8e3fb944a1"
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
