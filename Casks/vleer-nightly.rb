cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.2-nightly.20270101.517"
  sha256 arm:    "3c9789099e6a5ae431ae570759f10691aa1aa0d6da3b3bc35758fa12275b5a77",
         x86_64: "80a2ae08e75af0eedd1f622e19c27338a1f72bade020287004c4ac8b9bae73d9"

  url "https://cdn.vleer.app/nightly/Vleer-0.4.2-nightly.20270101.517-#{arch}.dmg"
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
