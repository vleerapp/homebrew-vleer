cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261205.468"
  sha256 arm:    "a1f2cc472fc544a87c548608ed8cc00297b14abe3e664e8c6895efc37dffc853",
         x86_64: "f11e924d99d6eff4394890ae3a7623e38934738d2bda622e3310ba8b37635308"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261205.468-#{arch}.dmg"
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
