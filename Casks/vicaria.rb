cask "vicaria" do
  arch arm:   "513638066e3222f72fcfe83e891a9cb483ffbb47b0a254c235cd75b413597012", intel: "afbe89a694e3ddc68fc58a02351856a0664dcae8875bd556b49b61566f6fe40b"

  version "1.0.4"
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
