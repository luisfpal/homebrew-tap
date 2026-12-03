cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.4.2"
  sha256 arm:   "eb19d69955d24830c3b4b1942490f0febbd6b6ff54f0e59e4a29739a93ef61f2",
         intel: "680fcc20788885f31f87fd8c132d203483324385429c8eb580c9e1ad1cf78bb5"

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
