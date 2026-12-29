class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.5.0-nightly.20261229.508-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.5.0-nightly.20261229.508"
  sha256 Hardware::CPU.arm? ? "cd3f99a36f0a79ee6552250440075f524eecd7e9724a9e5d4781fcc668d38b31" : "89acab69875f0406eeb60ac8739c4539423e821c5c0cd0c1a97d03920126c23f"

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
