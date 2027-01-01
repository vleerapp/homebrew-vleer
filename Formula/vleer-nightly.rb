class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.5.0-nightly.20270101.516-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.5.0-nightly.20270101.516"
  sha256 Hardware::CPU.arm? ? "f40f401f24cb7c111da4cc3b33033d5234002b526ae93ba432e1db061ed72e4b" : "b87f054e05261310edd73fb2253bc5099feeda21c89bd5fd48d137492f87777e"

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
