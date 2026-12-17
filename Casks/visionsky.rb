cask "visionsky" do
  version "1.1.0"
  sha256 "0a44ebe5a2241269f58f1609966e080a32b3075d27c60a95407435fbfcd0c778"

  url "https://github.com/yashp2303/visionsky/releases/download/v#{version}/VisionSky-#{version}-arm64.dmg"
  name "VisionSky"
  desc "Voice and text AI agent that controls the computer through Claude Code"
  homepage "https://github.com/yashp2303/visionsky"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "VisionSky.app"

  # The app is signed locally, not notarized by Apple: clear the download flag so it opens
  # without the "unidentified developer" / "damaged" prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/VisionSky.app"],
        must_succeed:   false,
        writable_paths: ["{{appdir}}/VisionSky.app"]
  end

  zap trash: [
    "~/.visionsky",
    "~/Library/Application Support/@visionsky",
  ]

  caveats <<~EOS
    VisionSky uses your own Claude Code login. Install and log in first:
      npm install -g @anthropic-ai/claude-code && claude

    Then open VisionSky, click "Allow all" (Accessibility and Screen Recording are
    listed as "devx-native"), and say "Hey Vision" or press Fn + Option.
  EOS
end
