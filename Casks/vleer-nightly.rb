cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261209.473"
  sha256 arm:    "e5cb796c04606b7964be687f65e0c680dc4b292f21c47491d8b0780e28ba13bd",
         x86_64: "4e8debe2943920b04c8d914b2c57599c34cbadab1770d52ad295a1dad8405e61"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261209.473-#{arch}.dmg"
  name "Vleer"
  desc "Music, but without the subscription (nightly build)"
  homepage "https://vleer.app/"

  auto_updates true
  conflicts_with cask: "vleer"
  depends_on :macos

  app "Vleer.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/Vleer.app"]
  end
end
