cask "muxin" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.20.3"
  sha256 arm:          "e40be8564d9059a06edbd8de53d6df6d91d0680b98a5fb5f62f0ea0c3bfa2e63",
         intel:        "e40be8564d9059a06edbd8de53d6df6d91d0680b98a5fb5f62f0ea0c3bfa2e63",
         arm64_linux:  "e3b0b15aa8b0258ed6a1289be94302525523538dd0d78a227c1407c11a645bb2",
         x86_64_linux: "f899c9f28b1dc2ae38c21ada6af08eb16e2f0867b63a8f3f1db73ca417dd1ade"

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
