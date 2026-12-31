# Homebrew cask for FluidMessages Web on Mac, published in the Lin8x/homebrew-tap repository.
# scripts/update-homebrew-tap fills in the version and SHA-256 and pushes it there on every release.
cask "fluidmessages-web" do
  version "0.79.0"

  on_arm do
    sha256 "8080872bc4cbb48ed942ccf7312fdaacc0197f8672d356373b9a2daa064c7e95"
    url "https://github.com/Lin8x/FluidMessages/releases/download/v#{version}/FluidMessages-Web-#{version}-macOS.dmg"
  end
  on_intel do
    sha256 "40d571cd57940c7c3f593a818be3f2f43c6b1f87658704361a7341bb16371ad0"
    url "https://github.com/Lin8x/FluidMessages/releases/download/v#{version}/FluidMessages-Web-#{version}-macOS-Intel.dmg"
  end
  name "FluidMessages Web"
  desc "Your phone's texts, calls and chats on your computer"
  homepage "https://github.com/Lin8x/FluidMessages"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "FluidMessages Web.app"

  # The app isn't notarized by Apple yet, so macOS would refuse to open it. Installing it through this tap means you
  # chose to trust it, so the download's quarantine flag is removed. Check the download first if you like:
  # https://github.com/Lin8x/FluidMessages/blob/main/docs/verify.md
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/FluidMessages Web.app"]
  end

  zap trash: "~/Library/Application Support/FluidMessages Web"

  caveats <<~EOS
    FluidMessages Web isn't notarized by Apple yet. This cask removes macOS's quarantine flag from it so it opens.
    To see your texts, link your Android phone in FluidMessages Web: Settings → Phone and other devices.
  EOS
end
