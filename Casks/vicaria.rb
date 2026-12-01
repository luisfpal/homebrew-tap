cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.3.0"
  sha256 arm:   "82a53b5c773e64e8d87fe38f51211ffa1a6007641a66b88d9aa4a10381229601",
         intel: "6ce08d88c652f1619f4971f8adb78e629ac8fc2162e3b9bbf594e85c48e12abe"

  url "https://github.com/luisfpal/vicaria/releases/download/v#{version}/Vicaria-Mac-#{arch}.dmg"
  name "Vicaria"
  desc "Read a book, ask it anything, keep what it taught you"
  homepage "https://github.com/luisfpal/vicaria"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Vicaria.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Vicaria.app"]
  end

  zap trash: [
    "~/Library/Application Support/io.github.luisfpal.vicaria",
    "~/Library/Caches/io.github.luisfpal.vicaria",
    "~/Library/WebKit/io.github.luisfpal.vicaria",
  ]
end
