cask "dictatelocal" do
  version "0.3.1"
  sha256 "657ecded80918367dd695105aa0341b0c8647a4ec6d3b7ad086a2bd03077198d"

  url "https://github.com/merkLui/DictateLocal/releases/download/v#{version}/DictateLocal-#{version}.dmg"
  name "DictateLocal"
  desc "On-device dictation from the menu bar, typed into any app"
  homepage "https://github.com/merkLui/DictateLocal"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "DictateLocal.app"

  # DictateLocal is signed but not notarized by Apple, so macOS would block the first launch
  # of the downloaded app. See https://github.com/merkLui/DictateLocal#faq
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/DictateLocal.app"],
        must_succeed: false
  end

  uninstall quit: "com.luismerk.DictateLocal"

  zap trash: [
    "~/Library/Application Support/DictateLocal",
    "~/Library/Application Support/FluidAudio/Models/cohere-transcribe-2.0-metal",
    "~/Library/Application Support/FluidAudio/Models/cohere-transcribe-2.0-nano",
    "~/Library/Application Support/FluidAudio/Models/nemotron-labs-unified-asr",
    "~/Library/Application Support/FluidAudio/Models/parakeet-ultra",
    "~/Library/Preferences/com.luismerk.DictateLocal.plist",
  ]
end
