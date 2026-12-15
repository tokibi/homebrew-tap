cask "patrol" do
  version "0.3.0"
  sha256 "433e064c71621c5f12c390ea6caa9fadbf7e891d32fe2ffd1cfbc6ba1712b361"

  url "https://github.com/tokibi/patrol/releases/download/v#{version}/Patrol-#{version}-macOS.zip"
  name "Patrol"
  desc "Menu bar app watching GitHub pull requests and issues matching search queries"
  homepage "https://github.com/tokibi/patrol"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Patrol.app"

  # Patrol is ad hoc signed and not notarized, so Gatekeeper would refuse to open the downloaded app
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Patrol.app"]
  end

  uninstall quit: "com.tokibi.Patrol"

  zap trash: [
    "~/Library/Application Support/com.tokibi.Patrol",
    "~/Library/Caches/com.tokibi.Patrol",
    "~/Library/HTTPStorages/com.tokibi.Patrol",
    "~/Library/Preferences/com.tokibi.Patrol.plist",
    "~/Library/WebKit/com.tokibi.Patrol",
  ]
end
