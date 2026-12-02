cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.4.0"
  sha256 arm:   "91536d827a42ca7dd59783089ede8a98429252a4997eac375c23b504c1c73dbf",
         intel: "aae937cda2817a02678588595f860ea6158da9d732ac3e42b6a234913c3bb375"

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
