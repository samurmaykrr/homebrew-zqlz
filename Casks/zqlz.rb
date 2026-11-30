cask "zqlz" do
  version "0.0.12"
  sha256 "1b9928b0cc2d4fed0152ce1681956c3e898291f39aa88ee20149351f25a08e8b"

  url "https://github.com/samurmaykrr/zqlz/releases/download/v#{version}/ZQLZ-aarch64.dmg"
  name "ZQLZ"
  desc "Database client and SQL editor"
  homepage "https://zqlz.dev"

  depends_on arch: :arm64

  app "ZQLZ.app"
  binary "#{appdir}/ZQLZ.app/Contents/MacOS/zqlz"

  # The app isn't notarized yet; without this Gatekeeper refuses to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ZQLZ.app"]
  end
end
