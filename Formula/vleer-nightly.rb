class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261202.460-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.3.0-nightly.20261202.460"
  sha256 Hardware::CPU.arm? ? "ea8b66a0aa1a9d250f0002e0ab0de5aa37e9bd22a1243f72b3c8eee27dd5422b" : "c33b13b20dfa7fecc25e850d3dfdf8df4161b18fec4e1d34f1a0fadb561a68dd"

  conflicts_with "vleer"

  def install
    odie "install macOS nightly via `brew install --cask vleer-nightly` instead" if OS.mac?

    bin.install "bin/vleer"
    share.install "share/applications", "share/icons"
    prefix.install "share/vleer/LICENSE"
  end

  test do
    system "#{bin}/vleer", "--version"
  end
end
