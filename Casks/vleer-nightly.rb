cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0-nightly.20261229.508"
  sha256 arm:    "fa24d775af30ec552832ab7ecac8323db535a8a76c48cf751d0fefd637f5c9aa",
         x86_64: "86ca4763d8ce0a56ceb77c9663953c1a77d2962bbd0f4f0a53e1099112ef1f97"

  url "https://cdn.vleer.app/nightly/Vleer-0.5.0-nightly.20261229.508-#{arch}.dmg"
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
