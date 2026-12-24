cask "unbloat" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "ba25fb50b9c4ff08152001e7faa44b8cc874431da8ca622a33cd8448295741d0",
         intel: "3ab1e69501e686ca1ef65229bd2022b4789dc633dfa453ff9187c79cc7239acf"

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
