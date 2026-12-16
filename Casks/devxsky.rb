cask "devxsky" do
  version "1.0.0"
  sha256 "b0b0a980a84d771b7208909fa125154e9eefbcb8c38c7ff51b354c147cf27c8d"

  url "https://github.com/yashp2303/devxsky/releases/download/v#{version}/DevXSky-#{version}-arm64.dmg"
  name "DevXSky"
  desc "Voice and text AI agent that controls the computer through Claude Code"
  homepage "https://github.com/yashp2303/devxsky"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "DevXSky.app"

  # The app is signed locally, not notarized by Apple: clear the download flag so it opens
  # without the "unidentified developer" / "damaged" prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/DevXSky.app"],
        must_succeed:   false,
        writable_paths: ["{{appdir}}/DevXSky.app"]
  end

  zap trash: [
    "~/.devxsky",
    "~/Library/Application Support/@devxsky",
  ]

  caveats <<~EOS
    DevXSky uses your own Claude Code login. Install and log in first:
      npm install -g @anthropic-ai/claude-code && claude

    Then open DevXSky, click "Allow all" (Accessibility and Screen Recording are
    listed as "devx-native"), and say "Hey Yash" or press Fn + Option.
  EOS
end
