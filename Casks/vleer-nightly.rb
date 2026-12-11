cask "vleer-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0-nightly.20261211.476"
  sha256 arm:    "c3d9ca984e2c52d9ff1d4ddcf8def0d792dc45767cbd29e7d0d3b572e8aea3a8",
         x86_64: "e38259a07b6eb8de33773162f95009b93058b60710edea07c38d9450481b519e"

  url "https://cdn.vleer.app/nightly/Vleer-0.3.0-nightly.20261211.476-#{arch}.dmg"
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
