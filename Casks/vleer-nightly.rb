cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.1-nightly.20261229.507"
  sha256 arm:    "843c3afc95a50b83710a05c27944ad77e90a8f4fbf8f87d44f7cd9aab6bde1d0",
         x86_64: "063aaa6096b30150f8e1e3e823047f2e2d0a40b1f5a90845262b79a0df2a4802"

  url "https://cdn.vleer.app/nightly/Vleer-0.4.1-nightly.20261229.507-#{arch}.dmg"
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
