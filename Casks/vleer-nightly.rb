cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261215.491"
  sha256 arm:    "0a30b7de9add1cee4e018d257798cde772f4be2de74b62803ce439f207bac5d8",
         x86_64: "793769051ebf8a97bc76f919fa6c1e6bfbc69ddf2e8219ca4d94897b0162ffb7"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261215.491-#{arch}.dmg"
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
