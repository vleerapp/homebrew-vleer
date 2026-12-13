cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261213.481"
  sha256 arm:    "ce4196e75ba5437a49a8af434d281bef199cc75643d421c09d62538570c4ad1b",
         x86_64: "65ce616ca5a09e9c576e3b209db7df2d9c7a1a8638a205423cea67c2706fe2ef"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261213.481-#{arch}.dmg"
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
