cask "unbloat" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "7fcad6f155b58fe79798dd9f86564d159a2d3d3774af2160c299961a6c22b5ef",
         intel: "352515995b4b6824419caa7cc73906c1b422ba45bfd72118f0a4304b8f3bae4a"

  url "https://github.com/ljinkai/unbloat/releases/download/v#{version}/Unbloat_#{version}_#{arch}.dmg"
  name "Unbloat"
  desc "Smart desktop disk cleaner for AI clients, local LLMs, and dev caches"
  homepage "https://ljinkai.github.io/unbloat/"

  app "Unbloat.app"

  zap trash: [
    "~/Library/Application Support/dev.unbloat.app",
    "~/Library/Caches/dev.unbloat.app",
    "~/Library/Preferences/dev.unbloat.app.plist",
  ]
end
