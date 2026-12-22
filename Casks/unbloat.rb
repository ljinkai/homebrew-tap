cask "unbloat" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "e145fafb9e508a033b6f4e1869e15d285fc7149684654493a467e016dffb5348",
         intel: "3aba141317103482ca669c8f7ba400b537f144cd08ed6cdd2d678430e9272104"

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
