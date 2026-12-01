class Bioassert < Formula
  desc "CLI tool for asserting properties of files in bioinformatics pipelines"
  homepage "https://github.com/PeterKneale/bioassert"
  version "6.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeterKneale/bioassert/releases/download/v6.1.0/bioassert-6.1.0-macos-arm64.tar.gz"
      sha256 "f2511aea3800a5d28161d83ab36cc82f61be5efa7f48a34272b5f1821874a0ab"
    end
    on_intel do
      url "https://github.com/PeterKneale/bioassert/releases/download/v6.1.0/bioassert-6.1.0-macos-x86_64.tar.gz"
      sha256 "aa06a2934ed170859c3fedfd994f0c607c09f26592e2786f84a4506d8239fccf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PeterKneale/bioassert/releases/download/v6.1.0/bioassert-6.1.0-linux-x86_64.tar.gz"
      sha256 "50760861fe315913fa97aa48e7addc365580449fddb300bb1967a1fc25e60dbc"
    end
    on_arm do
      url "https://github.com/PeterKneale/bioassert/releases/download/v6.1.0/bioassert-6.1.0-linux-arm64.tar.gz"
      sha256 "0113e02b52b241a722596df146ba4d7c2caa8644b9eeb192524b78d6ee8612a2"
    end
  end

  def install
    bin.install "bioassert"
  end

  test do
    assert_match "bioassert #{version}", shell_output("#{bin}/bioassert --version")
  end
end
