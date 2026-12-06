cask "nativity" do
  version "1.6.0"
  sha256 "9b2f84ddeb072de53cb0a65d778c862ae2e6eea31dd3b717c9f371fd3c27a4ae"

  url "https://github.com/asitkhanda/nativity-macos-releases/releases/download/v#{version}/Nativity-#{version}.dmg"
  name "Nativity"
  desc "Voice typing in English and 22 Indian languages, on your Mac"
  homepage "https://speaknativity.com/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Nativity.app"

  caveats <<~EOS
    Nativity is Developer ID signed and notarized. It should open normally from Applications or Homebrew.
  EOS

  zap trash: [
    "~/Library/Containers/space.asit.nativity",
  ]
end
