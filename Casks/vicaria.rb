cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.4.1"
  sha256 arm:   "ab29165712e390a144578f84ac8fff9c97eaf46cfee8163ab56297fa116133cb",
         intel: "c0d96e24bdd3575bcaa814e194e901a6667562171c296a4a250372467446b68f"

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
