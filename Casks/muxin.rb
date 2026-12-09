cask "muxin" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.20.0"
  sha256 arm:          "01ef710cdf3293c813a68079f1a53653ff9f5c29cc5fc1148f4b66c7786a5be2",
         intel:        "01ef710cdf3293c813a68079f1a53653ff9f5c29cc5fc1148f4b66c7786a5be2",
         arm64_linux:  "7ac6dbab928fe7253bbd8e1e7428c6eb4b12a46672333e8af61a81832e3efd3d",
         x86_64_linux: "7528067b1b81fb9b8a377e8a77cb66e3ee88d70a8b7851b8cf933eaaeae14b32"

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
