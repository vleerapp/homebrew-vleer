cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261213.487"
  sha256 arm:    "b5f89c49f00e043f1d2d5034a299cfa6db97ffcfd0f543e0001329f0d48824c9",
         x86_64: "8d2c94000c0171656d748b9a32bab13bdcdbe7c6eb994bd7bf093b5c4eaceeb3"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261213.487-#{arch}.dmg"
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
