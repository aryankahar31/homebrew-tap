class RunxLauncher < Formula
  desc "Run any project with the exact runtime versions it declares"
  homepage "https://github.com/aryankahar31/runx"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aryankahar31/runx/releases/download/v0.7.3/runx-macos-arm64.tar.gz"
      sha256 "09685eff96848bfd0dbe1590aec0c9055128ab87877a8f93fb1f74df1260986b"
    else
      url "https://github.com/aryankahar31/runx/releases/download/v0.7.3/runx-macos-x64.tar.gz"
      sha256 "1fc1c25af1c0658214cb75e1caab2018db90a033333a14d14a2a721b089013b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aryankahar31/runx/releases/download/v0.7.3/runx-linux-arm64.tar.gz"
      sha256 "cb2b5dfb86a79e276a82a6d2c4d71aa04f3a6e79da3d069d6c4c1999b00b8e7e"
    else
      url "https://github.com/aryankahar31/runx/releases/download/v0.7.3/runx-linux-x64.tar.gz"
      sha256 "7fc383ad3cd84684f1542bb76fb634cf05dc0b38c0fa97a268f347965169e2cf"
    end
  end

  def install
    bin.install "runx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runx --version")
  end
end
