cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261202.460"
  sha256 arm:    "eeaf1cb3438f99a2bead09d929a193d16a052d2fa61b483d550587fe11fbca03",
         x86_64: "143f5553a64d084d576e5a91e12674e5eb0e8406b7380bcb85e167afae27d521"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261202.460-#{arch}.dmg"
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
