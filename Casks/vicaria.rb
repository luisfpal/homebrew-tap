cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.4.1"
  sha256 arm:   "3e6814a3142b6ce0d1549f9873bf2a3ceb60f6c670436147ad161992b0649585",
         intel: "a2c83ad2bcb6c7f3cf01e396ece15c347fcc4bc38b666560bd9380e2f53f2534"

  url "https://github.com/luisfpal/vicaria/releases/download/v#{version}/Vicaria-Mac-#{arch}.dmg"
  name "Vicaria"
  desc "Reader for books and articles that reads aloud and answers from the text"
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
