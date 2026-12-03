class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261203.465-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.3.0-nightly.20261203.465"
  sha256 Hardware::CPU.arm? ? "0f4ad64aef65cb20ddf6c91b58ec90bbd75f54a2bbc1ae8e29d52b1a233546f9" : "b1ffc18dddab942bca051ff276044bf3abdc169b5c6bf91791266dce98bc209b"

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
