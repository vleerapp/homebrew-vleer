cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0-nightly.20270101.516"
  sha256 arm:    "6295e903ec4552ad6e79bb87fddc713cc7ea33f6462140b88c34cc2d142669e3",
         x86_64: "08a24058779630fd5ed9a956a5b18cbf10c85df25c9aee889f38c629e9c96a64"

  url "https://cdn.vleer.app/nightly/Vleer-0.5.0-nightly.20270101.516-#{arch}.dmg"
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
