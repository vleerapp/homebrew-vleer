class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261215.491-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.3.0-nightly.20261215.491"
  sha256 Hardware::CPU.arm? ? "fafc99f4a15e1c9e7ec2b3ebe74dab52d1dfaf2d506f0005cb6195515e234018" : "2a94858efa96eacd841d58327189555aaf72ede9bcbc75702e674689f2354840"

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
