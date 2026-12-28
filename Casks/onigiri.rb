cask "onigiri" do
  version "3.1"
  sha256 "544a4ecdadc8a886ed8ee6fd024f5485f5fa954844e52de185f9468a7030be43"

  url "https://github.com/joan-chiangwq/onigiri/releases/download/v#{version}/Onigiri-#{version}.dmg"
  name "Onigiri"
  desc "Menu bar app that keeps your Mac awake"
  # joan-chiangwq/onigiri is the public distribution repo (releases only;
  # the source lives in a private repo).
  homepage "https://github.com/joan-chiangwq/onigiri"

  depends_on macos: :big_sur

  app "Onigiri.app"
  binary "#{appdir}/Onigiri.app/Contents/Helpers/onigiri"

  zap trash: [
    "~/Library/Preferences/com.onigiri.Onigiri.plist",
  ]

  caveats <<~EOS
    To use Onigiri with an AI agent, open Onigiri Settings > Sessions > Use with AI Agents.
    Guide: https://github.com/joan-chiangwq/onigiri/blob/main/AGENT_SETUP.md
  EOS
end
