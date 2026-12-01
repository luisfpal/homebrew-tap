cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.2.8"
  sha256 arm:   "aeb620d26acd0beac9647ff6e9d94cc9de072bc829a383b0a1070ab122e464cb",
         intel: "0573f69be8c698000fc47be56502f9258f10dfe88319cf66043aa2d1f07157ec"

  url "https://github.com/luisfpal/vicaria/releases/download/v#{version}/Vicaria-Mac-#{arch}.dmg"
  name "Vicaria"
  desc "Local-first book and essay reader with AI explanations, offline audio, and sync"
  homepage "https://github.com/luisfpal/vicaria"

  app "Vicaria.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Vicaria.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/io.github.luisfpal.vicaria",
    "~/Library/Caches/io.github.luisfpal.vicaria",
    "~/Library/WebKit/io.github.luisfpal.vicaria",
  ]
end
