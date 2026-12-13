class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261213.481-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.3.0-nightly.20261213.481"
  sha256 Hardware::CPU.arm? ? "6a0a3fd01f2ee9a132823e5a7f4f5e5d9eaa10bf884fbd5d6d609dad248863a6" : "ca4199e079f6e74e86dbc236ac2707b8adc55185a4f7ffd8eeb1ed36dfce5d7e"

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
