class RunxLauncher < Formula
  desc "Run any project with the exact runtime versions it declares"
  homepage "https://github.com/aryankahar31/runx"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aryankahar31/runx/releases/download/v0.7.4/runx-macos-arm64.tar.gz"
      sha256 "8357308afab1f850ae93ddb37566fe7c18004ec4d9664850b1d482316769500c"
    else
      url "https://github.com/aryankahar31/runx/releases/download/v0.7.4/runx-macos-x64.tar.gz"
      sha256 "6e8cffa3441afda793e4ff1820f1407e31e4a131669b8dda5b1d5e9936ee07c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aryankahar31/runx/releases/download/v0.7.4/runx-linux-arm64.tar.gz"
      sha256 "3ec57f71922456074512b82b4cb527e5040e631ce259f768e9cd617515a0ccda"
    else
      url "https://github.com/aryankahar31/runx/releases/download/v0.7.4/runx-linux-x64.tar.gz"
      sha256 "2d616d1bb25856730fe6cd940a175712da686cf73c843ce2ae3a147977103765"
    end
  end

  def install
    bin.install "runx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runx --version")
  end
end
