cask "dictatelocal" do
  version "0.3.2"
  sha256 "d1647dc7819ed89e22772e057a91c5abc93c8b9f570026e6be90776ed15bf860"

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
