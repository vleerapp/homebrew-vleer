class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.2.1-nightly.20261202.462-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.2.1-nightly.20261202.462"
  sha256 Hardware::CPU.arm? ? "55af0e926e545316d4bb46c627c05d7f2cb62d3a05b2930c125a72c523ae8527" : "b4bab80e7fd880a3cd2d0e5ea523f861d40d42579924e018d7ad4f316ad25e56"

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
