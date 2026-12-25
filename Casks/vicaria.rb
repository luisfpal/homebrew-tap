cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.4.0"
  sha256 arm:   "7e8432da145f033f938b3c31af417517db7a5eb326b559f73d725ffcce92d5c2",
         intel: "2d82223ea1c92a04d1dd309e3c49875d9dc53d5c5b792a799f19b92f87800461"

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
