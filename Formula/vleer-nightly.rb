class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261214.490-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.3.0-nightly.20261214.490"
  sha256 Hardware::CPU.arm? ? "c931aa2a5d8ca3211bc589fb49ad84fed9fa7f60dd910e5ae741fb41a7a03f20" : "3e96359631468ff9e7f3eb6faaf95fd0e29c9d31815a6a20d91560ff1eea3ffb"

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
