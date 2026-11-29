cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.1-nightly.20261129.456"
  sha256 arm:    "f8d9d425e8bec4480875ef692408994a82f640b05d7ebc19f5de5807e650f93f",
         x86_64: "72f2babd22f0470ad94bb436fedb60a21023471d643bf8c7896c87075b38468b"

  url "https://cdn.vleer.app/nightly/Vleer-0.2.1-nightly.20261129.456-#{arch}.dmg"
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
