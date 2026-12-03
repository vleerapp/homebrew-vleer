cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261203.465"
  sha256 arm:    "9fb06a90a59540773204c2d3f0d40b2c2a2dfd102dfcad97870874963808ddaf",
         x86_64: "6cee28bcb6150b23b0a95078395d10d7363a8138672bf1e6f4f88bd6edd5ea25"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261203.465-#{arch}.dmg"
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
