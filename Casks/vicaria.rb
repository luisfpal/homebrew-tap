cask "vicaria" do
  arch arm:   "19b069ad57898353feeecb4c781fd17a8f37effc3e61a2425a741e85fc5a9d94", intel: "59a7dccb5085ec9279a4bdc1920a3bc9501ec58a074613a5188b3562fbbf567c"

  version "1.0.5"
  sha256 arm:   "597646d4a2925015392ebaedd5a786b4b885d2adee0e54e8214b7a4654519f89",
         intel: "c61fb7fc5594fe80a02c3a0f3d416e8e9ab12a0e4635bafdf1fde81a1f499286"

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
