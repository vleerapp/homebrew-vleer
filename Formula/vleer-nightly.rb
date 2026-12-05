class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261205.468-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.3.0-nightly.20261205.468"
  sha256 Hardware::CPU.arm? ? "a5fff6c69f716119fcb2e79d25862b379bd7dc651bdda48392de60cd0a230839" : "08d92a7dd35c10c48d202b6eaec85b2f4d7110b9fcc26f861e26203218f2cd99"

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
