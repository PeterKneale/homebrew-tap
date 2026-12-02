class Bioassert < Formula
  desc "CLI tool for asserting properties of files in bioinformatics pipelines"
  homepage "https://github.com/PeterKneale/bioassert"
  version "7.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeterKneale/bioassert/releases/download/v7.0.0/bioassert-7.0.0-macos-arm64.tar.gz"
      sha256 "284eb291ef588bc2e72223830ff74756dc6c21449674ed2e31d6d0877b256eab"
    end
    on_intel do
      url "https://github.com/PeterKneale/bioassert/releases/download/v7.0.0/bioassert-7.0.0-macos-x86_64.tar.gz"
      sha256 "635243d4f22aaad6f3e28d85601c7f68aed19f5bdee4dcb59cf1894c5fd85fe5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PeterKneale/bioassert/releases/download/v7.0.0/bioassert-7.0.0-linux-x86_64.tar.gz"
      sha256 "ef646f32bfdf4439c708fec6dd97c6c4dfe95fd6e44122a6ded9b5871ffc70cb"
    end
    on_arm do
      url "https://github.com/PeterKneale/bioassert/releases/download/v7.0.0/bioassert-7.0.0-linux-arm64.tar.gz"
      sha256 "156e59e5703c66f4b07956a4e746cea3475b10601af6daa356a1a95457be93fc"
    end
  end

  def install
    bin.install "bioassert"
  end

  test do
    assert_match "bioassert #{version}", shell_output("#{bin}/bioassert --version")
  end
end
