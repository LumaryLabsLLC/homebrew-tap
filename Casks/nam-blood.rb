cask "nam-blood" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:          "a540eeeddd310a1c8d29ce8a3cabbf62f2a466bc940b89ccc659da3c97fcaca2",
         intel:        "a540eeeddd310a1c8d29ce8a3cabbf62f2a466bc940b89ccc659da3c97fcaca2",
         x86_64_linux: "59f5d8c279c623e88e46f7a43c1157f42513695d3b7576982fe4590b99073af9"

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
