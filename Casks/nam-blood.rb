cask "nam-blood" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:          "6fd9453056fa6f9a773626422ce328486fc0306743f17c09a4161f0bf1a68f9e",
         intel:        "6fd9453056fa6f9a773626422ce328486fc0306743f17c09a4161f0bf1a68f9e",
         x86_64_linux: "c60ae9ecc90deedb4cc66dd183989b98995f1493cd5adf6af77ae5021ed91c95"

  on_macos do
    url "https://github.com/LumaryLabsLLC/namblood/releases/download/v#{version}/NAM-Blood-#{version}-macOS.dmg"

    depends_on arch: :arm64
    depends_on macos: :sequoia

    app "NAM Blood.app"

    uninstall quit: "org.namblood.app"
  end
  on_linux do
    url "https://github.com/LumaryLabsLLC/namblood/releases/download/v#{version}/NAM-Blood-#{version}-Linux-x64.tar.gz"

    depends_on arch: :x86_64

    binary "NAM-Blood-#{version}-Linux-x64/namblood"
    artifact "NAM-Blood-#{version}-Linux-x64/nam-blood.desktop",
             target: "~/.local/share/applications/nam-blood.desktop"
    artifact "NAM-Blood-#{version}-Linux-x64/NAMBlood-icon.png",
             target: "~/.local/share/icons/hicolor/512x512/apps/nam-blood.png"

    preflight_steps do
      write_file "NAM-Blood-#{version}-Linux-x64/nam-blood.desktop", <<~DESKTOP
        [Desktop Entry]
        Type=Application
        Name=NAM Blood
        Comment=Neural Amp Modeler with TONE3000 tones
        Exec={{HOMEBREW_PREFIX}}/bin/namblood
        Icon=nam-blood
        Categories=AudioVideo;Audio;Music;
        Terminal=false
      DESKTOP
    end
  end

  name "NAM Blood"
  desc "Amp sim for Neural Amp Modeler captures, with a TONE3000 browser"
  homepage "https://github.com/LumaryLabsLLC/namblood"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  zap trash: [
    "~/.cache/nam-blood",
    "~/.config/nam-blood",
    "~/Library/Application Support/NAM Blood",
    "~/Library/Caches/NAM Blood",
  ]

  caveats <<~EOS
    NAM Blood updates itself (Settings > Updates); brew upgrade works too.
    Your presets and downloads in ~/Music/NAM Blood are kept, even by brew uninstall --zap.
    The CLAP, VST3 and Audio Unit plugins (macOS) are a separate download:
      https://github.com/LumaryLabsLLC/namblood/releases/latest
  EOS
end
