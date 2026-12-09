cask "nativity" do
  version "1.8.0"
  sha256 "d8b87097e5df9ec1cfd4a03eaf2c6120ef9366db2e85715e4a64a1d50db06e2b"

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
