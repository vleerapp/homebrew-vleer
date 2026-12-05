cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.1-nightly.20261205.469"
  sha256 arm:    "84deb14f594ef760c741024ee8ba7ac01db21fa9c820d38e325458b458c93d69",
         x86_64: "2448b82faf3181bdaed31a6d5e7c678c948c8ce3c6d99f6544809f962e26b19f"

  url "https://cdn.vleer.app/nightly/Vleer-0.2.1-nightly.20261205.469-#{arch}.dmg"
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
