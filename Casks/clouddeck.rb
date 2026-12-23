cask "clouddeck" do
  arch arm: "aarch64"

  version "0.6.0"
  sha256 "f102090477144872fd8244455a912a348ebd1463c99960f2dc5bd6d49eb70be2"

  url "https://github.com/eginez/clouddeck-releases/releases/download/v#{version}/CloudDeck-#{version}-macos-#{arch}.tar.gz"
  name "CloudDeck"
  desc "Browse and manage AWS and Google Cloud instances"
  homepage "https://clouddeck.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "CloudDeck.app"

  # The app is ad-hoc signed and not notarized, so macOS would block the
  # first launch. Clear the quarantine flag that the download put on it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/CloudDeck.app"],
                   sudo: false
  end

  zap trash: "~/.config/clouddeck"
end
