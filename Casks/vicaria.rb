cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.2.9"
  sha256 arm:   "6d8887b186994770f0a4a7c0094e8875f3fadf336cca3ef97dd69009b661b91a",
         intel: "229ca995a76b18a8d07bbb607f8983e81ac180b45abb9666f5d7b56ceffd44c8"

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
