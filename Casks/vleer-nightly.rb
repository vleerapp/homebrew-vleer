cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261210.474"
  sha256 arm:    "74257cdac6b7b00051cd88abc4986cb6a8fb2c22d50ffd09a87b25958f8fff26",
         x86_64: "2b64fdf54ca58b6c9f75962a0b985f9ea0950358661e7ae2b69fe45054f568a4"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261210.474-#{arch}.dmg"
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
