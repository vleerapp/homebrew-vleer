class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.2.1-nightly.20261128.455-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.2.1-nightly.20261128.455"
  sha256 Hardware::CPU.arm? ? "89ba853323580fd76fcf7e77057bb0066650349f766532403d62d4d8cd1814ac" : "0b5d3a4726d47a7c4be3ed015bffe20f2794ff38de934c5031c6b4d76427227c"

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
