cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.1-nightly.20261128.455"
  sha256 arm:    "5b493460149011d0af87bfa96836331b2c589b43d8c1a217603c66289924fb1d",
         x86_64: "9aa6c4edd0b753dd44e1bbd992ff14606e6b93a8c240920e0905bbf938477d20"

  url "https://cdn.vleer.app/nightly/Vleer-0.2.1-nightly.20261128.455-#{arch}.dmg"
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
