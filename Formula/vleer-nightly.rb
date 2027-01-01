class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.4.2-nightly.20270101.517-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.4.2-nightly.20270101.517"
  sha256 Hardware::CPU.arm? ? "340e9fc00369da54e6eb5f18caa05a113bdec2be16e2cf9400b5c77058129ca5" : "48bb5964a987c89d1b2d5878f0d0637fce4c15969b2b25b52025b41c9fbd7e11"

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
