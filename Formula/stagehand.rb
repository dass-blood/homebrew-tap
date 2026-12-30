class Stagehand < Formula
  desc "Headless semantic UI automation and replay CLI for Blood pkg/ui apps"
  homepage "https://dass-blood.github.io/stagehand/"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/stagehand/releases/download/v0.1.0/stagehand-v0.1.0-macos-arm64.tar.gz"
      sha256 "32a30ef189ae8496ce714a796f8ae81378c479ec4ba3b2aa9541bb2663d370ff"
    else
      url "https://github.com/dass-blood/stagehand/releases/download/v0.1.0/stagehand-v0.1.0-macos-x86_64.tar.gz"
      sha256 "9e15dfa36bbbc17019227a8969fb4a708b1a557e05e34847d5d7480b7254ded7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dass-blood/stagehand/releases/download/v0.1.0/stagehand-v0.1.0-linux-arm64.tar.gz"
      sha256 "12d19c9dfd8585e0f944cf6fbecd590fb260e01618b0f6da12d46731075d56bb"
    else
      url "https://github.com/dass-blood/stagehand/releases/download/v0.1.0/stagehand-v0.1.0-linux-x86_64.tar.gz"
      sha256 "ab3b839331abb0a84d75a640bfcade8c08f0e8db8c76e9aca55ecbffb1e44abe"
    end
  end

  def install
    bin.install "stagehand"
    doc.install "docs/protocol.md" if File.exist?("docs/protocol.md")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stagehand --version")
  end
end
