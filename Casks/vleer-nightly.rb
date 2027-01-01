cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0-nightly.20270101.518"
  sha256 arm:    "191edc933091b6723a30ce358f75cdb6a83c3b2a7b26298a57fc0bf637489db7",
         x86_64: "6961f9862d25f9abc3c9edb6870a86a35f56d29717e3a2bc724c23e636ac95e6"

  url "https://cdn.vleer.app/nightly/Vleer-0.5.0-nightly.20270101.518-#{arch}.dmg"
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
