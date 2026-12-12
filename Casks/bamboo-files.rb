cask "bamboo-files" do
  version "0.7.0"
  sha256 "4ba296605855dd6e238fa992ae2eca81439a3cc501e415ad3ef13774b48ff92b"

  url "https://github.com/TursiThePanda/bamboo-files/releases/download/v#{version}/Bamboo-Files-#{version}.dmg"
  name "Bamboo Files"
  desc "File manager with servers, archives and Android phones"
  homepage "https://github.com/TursiThePanda/bamboo-files"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bamboo Files.app"

  uninstall launchctl: "cz.red-panda.bamboo.phones.agent",
            quit:      [
              "cz.red-panda.bamboo",
              "cz.red-panda.bamboo.phones",
            ],
            delete:    "~/Library/LaunchAgents/cz.red-panda.bamboo.phones.agent.plist"

  zap trash: [
    "~/Library/Caches/cz.red-panda.bamboo",
    "~/Library/HTTPStorages/cz.red-panda.bamboo",
    "~/Library/HTTPStorages/cz.red-panda.bamboo.binarycookies",
    "~/Library/Logs/Bamboo Phones.log",
    "~/Library/Preferences/cz.red-panda.bamboo.plist",
    "~/Library/WebKit/cz.red-panda.bamboo",
  ]

  caveats <<~EOS
    Bamboo Files is not signed with a paid Apple developer certificate. The first time
    you open it, allow it in System Settings > Privacy & Security > Open Anyway.
    After that it updates itself.
  EOS
end
