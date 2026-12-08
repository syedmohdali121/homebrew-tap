cask "simplemutemac" do
  version "1.3.1,19"
  sha256 "55004aa0b167ceda0ad4f196103004882beb0ac03c5fb5cda7fa2323c8f6f55b"

  url "https://github.com/syedmohdali121/SimpleMuteMac/releases/download/v#{version.csv.first}/SimpleMuteMac-#{version.csv.first}-#{version.csv.second}.dmg"
  name "SimpleMuteMac"
  desc "Mute the microphone from anywhere with one shortcut"
  homepage "https://syedmohdali121.github.io/SimpleMuteMac/"

  livecheck do
    url :url
    regex(/SimpleMuteMac[._-]v?(\d+(?:\.\d+)+)[._-](\d+)\.dmg/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["name"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "SimpleMuteMac.app"

  # Not notarized by Apple: signed with SimpleMuteMac's own certificate, and the dmg is
  # checked against the sha256 above.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/SimpleMuteMac.app"]
  end

  uninstall quit: "io.github.syedmohdali121.simplemutemac"

  zap trash: [
    "~/Library/Application Support/Arc/User Data/NativeMessagingHosts/io.github.syedmohdali121.simplemutemac.json",
    "~/Library/Application Support/BraveSoftware/Brave-Browser/NativeMessagingHosts/io.github.syedmohdali121.simplemutemac.json",
    "~/Library/Application Support/Chromium/NativeMessagingHosts/io.github.syedmohdali121.simplemutemac.json",
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/io.github.syedmohdali121.simplemutemac.json",
    "~/Library/Application Support/Microsoft Edge/NativeMessagingHosts/io.github.syedmohdali121.simplemutemac.json",
    "~/Library/Application Support/SimpleMuteMac",
    "~/Library/Logs/SimpleMuteMac",
    "~/Library/Preferences/io.github.syedmohdali121.simplemutemac.plist",
  ]
end
