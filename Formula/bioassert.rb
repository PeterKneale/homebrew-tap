class Bioassert < Formula
  desc "CLI tool for asserting properties of files in bioinformatics pipelines"
  homepage "https://github.com/PeterKneale/bioassert"
  version "6.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeterKneale/bioassert/releases/download/v6.0.0/bioassert-6.0.0-macos-arm64.tar.gz"
      sha256 "d723c75a66d2a7788fe0f7915dce0eb536fc8dabac6c8d7deac7baf5b3eaa42a"
    end
    on_intel do
      url "https://github.com/PeterKneale/bioassert/releases/download/v6.0.0/bioassert-6.0.0-macos-x86_64.tar.gz"
      sha256 "32e6da3ba5acf91e7ad9a238bcdbd5c3f32868aef03a811e002157a7527f0210"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PeterKneale/bioassert/releases/download/v6.0.0/bioassert-6.0.0-linux-x86_64.tar.gz"
      sha256 "44870db6a860a581d06e4e98594dbb5534f209612eb460d5a6007a11cec291b8"
    end
    on_arm do
      url "https://github.com/PeterKneale/bioassert/releases/download/v6.0.0/bioassert-6.0.0-linux-arm64.tar.gz"
      sha256 "5301705c21abf144c41bd756ce50bfe4f1f57a0501cbbb1080489bd340146b74"
    end
  end

  def install
    bin.install "bioassert"
  end

  test do
    assert_match "bioassert #{version}", shell_output("#{bin}/bioassert --version")
  end
end
