cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261213.485"
  sha256 arm:    "fa7a39f5372f8459e327c41801cdbac854468d1ca90cc322561da113f4f38eab",
         x86_64: "f945332a9d2d795d98cd66061b246c830d06997e83efe349c1798fb2b44d7301"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261213.485-#{arch}.dmg"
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
