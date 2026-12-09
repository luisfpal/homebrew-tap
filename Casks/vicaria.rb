cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.0.0"
  sha256 arm:   "048b5dc6fd4156e887725fb7a6cca95a9fe1bf0a365c7086b1499403913e07dd",
         intel: "3421311db3c9dc1ef663055b03cc0ea9629d1821991dd2fac0d9e2143eb115d4"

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
