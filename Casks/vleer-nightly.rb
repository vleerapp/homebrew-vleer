cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.1-nightly.20261203.466"
  sha256 arm:    "dc91301a7f9237f0297653066e4eb4e058c59476312f16c5bb49d43a27929f64",
         x86_64: "8c088c36c67878f364c7f8662d0dbd982e7ea7f3f5cf0b7dd392578aaf35089c"

  url "https://cdn.vleer.app/nightly/Vleer-0.2.1-nightly.20261203.466-#{arch}.dmg"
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
