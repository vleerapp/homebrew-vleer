class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.5.0-nightly.20261231.511-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.5.0-nightly.20261231.511"
  sha256 Hardware::CPU.arm? ? "8e186586806e9ef9e379b01f501500a6094ada03bbc993fe8fec41a61ce7e208" : "e5a5072bc68929527e01094540b1d082c724d8018c57f845e8343894b185e3d8"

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
