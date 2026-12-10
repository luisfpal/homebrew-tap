cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.0.2"
  sha256 arm:   "26a9135992b3c6c7c357dc42bf77d19f3a7a3ff4ac764e0d5a13117c221ac200",
         intel: "f35ee49ff2e199341a72b6d04240b28cdb8c59270d94d8c6b35c3bf7d714f393"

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
