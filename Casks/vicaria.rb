cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.0.1"
  sha256 arm:   "62832eb343c9d801e66ccf2575a6e004547c17a2d64d76c8d70b910fdf6516f0",
         intel: "5ad1bc2212483a0d49e0a16bfbdeecb4ab7c277d63160a5c0f2980ff0c6727ba"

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
