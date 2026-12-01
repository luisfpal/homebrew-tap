cask "vicaria" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "1.2.7"
  sha256 arm:   "cb54f5d3f6ffa2baf62af0fc697698d474a18359ab97758aaecd50ea4ef3aa91",
         intel: "bf2f277e4025b89444ed9672d164901b2cbec88dd92d4b124e4e2228796d5943"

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
