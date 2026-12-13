class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261213.485-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.3.0-nightly.20261213.485"
  sha256 Hardware::CPU.arm? ? "d4e25408b4377abd621fef6be9143098f756fa3f0858c505b811c66dd5c66acd" : "1cbbcb5ccc79bebda185cdafe81f6535c51d547e92337b489617e9e6b6850263"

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
