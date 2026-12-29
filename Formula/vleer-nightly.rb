class VleerNightly < Formula
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app"
  url "https://cdn.vleer.app/nightly/Vleer-0.4.1-nightly.20261229.507-#{Hardware::CPU.arm? ? "aarch64" : "x86_64"}.tar.gz"
  version "0.4.1-nightly.20261229.507"
  sha256 Hardware::CPU.arm? ? "197e056bd2fcee2af6c9241c7da421960cd76e09948f3056e5d44f9da5a4aa2a" : "d9273a0f6123d53c48dbedf6a14627e5b4a13b9108c0fe721ac5379ced04a897"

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
