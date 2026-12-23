cask "muxin" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.20.6"
  sha256 arm:          "de97204d4c0f2f5c50d46965b1fce5371bb6a201b0667a2a1c1d4fd3b6d2c3aa",
         intel:        "de97204d4c0f2f5c50d46965b1fce5371bb6a201b0667a2a1c1d4fd3b6d2c3aa",
         arm64_linux:  "85f7c4c0ddcbec0b54b99fbc2adda8e7b3c57d10b51105df0896aae1782ac6f7",
         x86_64_linux: "7a54ef5033be53f42163da3f200c476a6c5f7d12c0cc19273b02c836e4c19278"

  on_macos do
    url "https://github.com/LumaryLabsLLC/muxin/releases/download/v#{version}/Muxin-#{version}-macos.dmg"

    depends_on macos: :monterey

    app "Muxin.app"
    binary "#{appdir}/Muxin.app/Contents/MacOS/muxin"
    binary "#{appdir}/Muxin.app/Contents/MacOS/muxin", target: "muxen"
  end
  on_linux do
    url "https://github.com/LumaryLabsLLC/muxin/releases/download/v#{version}/Muxin-#{version}-linux-#{arch}.tar.gz"

    binary "Muxin/muxin"
    binary "Muxin/muxin", target: "muxen"
    artifact "Muxin/muxin.desktop", target: "~/.local/share/applications/muxin.desktop"

    preflight_steps do
      inreplace "Muxin/muxin.desktop", "Exec=muxin", "Exec={{HOMEBREW_PREFIX}}/bin/muxin"
      inreplace "Muxin/muxin.desktop", "Icon=muxin", "Icon={{staged_path}}/Muxin/muxin.png"
    end
  end

  name "Muxin"
  desc "All your machines in one app, for you and your AI agents"
  homepage "https://muxin.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  zap trash: [
    "~/.cache/muxen",
    "~/.config/muxen",
    "~/.config/muxin",
    "~/.muxen",
    "~/Library/Caches/muxen",
    "~/Library/Preferences/com.lumarylabs.muxen.plist",
  ]
end
