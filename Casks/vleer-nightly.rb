cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.1-nightly.20261202.462"
  sha256 arm:    "83e35bc7a01e0cea6f590e425ec70edf7e3a22c27a7c3970fbd3f8d158c258d0",
         x86_64: "616952487ffd91dc240742f865c52ee223766856c5d64cecd780630e80297119"

  url "https://cdn.vleer.app/nightly/Vleer-0.2.1-nightly.20261202.462-#{arch}.dmg"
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
