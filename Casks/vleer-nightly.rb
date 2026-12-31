cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0-nightly.20261231.511"
  sha256 arm:    "5f43b03261245c311e7af7274d58733a7e290bbb961460f42a67f75af54bb8fe",
         x86_64: "028cbe9a7ffaf28ffe4185e12d8b54c32cc7e681e55f429b2d8deb9420dddc53"

  url "https://cdn.vleer.app/nightly/Vleer-0.5.0-nightly.20261231.511-#{arch}.dmg"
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
