cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.2.4"
  sha256 arm:   "5ac6750eb3b4f20219f50b67a9729abeeab319cd1a0666ac11caa5462c9f57d0",
         intel: "022c762559698c82c859e1ed29c9d2a3daed3598949ed0f1931b81b7e035ee90"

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
