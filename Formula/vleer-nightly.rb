class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.5.0-nightly.20270101.518-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.5.0-nightly.20270101.518"
  sha256 Hardware::CPU.arm? ? "c619d029753e556e37f5326ccbc12e14c2270fe9f39ba37f63d445424a0e6184" : "d2649c05fd127b1b54b9ea2ebeba65ad10baf447b1f6bf944ca8c9fd14e77710"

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
