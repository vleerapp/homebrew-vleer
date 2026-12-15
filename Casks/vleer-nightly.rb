cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261214.490"
  sha256 arm:    "2699d6df1e932850c619b3088250e1186a222c0e88dbfa271b371034756d57d7",
         x86_64: "d5b58868aa2fcc5bbcc9e2ffb2af7f5cb419bc25eb364fd3f685ccad0d651020"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261214.490-#{arch}.dmg"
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
