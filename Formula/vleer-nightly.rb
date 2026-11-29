class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.2.1-nightly.20261129.456-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.2.1-nightly.20261129.456"
  sha256 Hardware::CPU.arm? ? "642fdb0313222418b5d3a96f207815de620c117ce938b001bdc97332a55098ff" : "282f6cda40483183af08c3697974b3f59e4987c6adcd40c43746b00febb608f0"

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
