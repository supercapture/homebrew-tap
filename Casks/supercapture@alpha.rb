# SuperCapture's alpha for Homebrew: `brew install --cask supercapture/tap/supercapture@alpha`.
# The app updates itself (crates/app/src/updates.rs), so the cask says
# auto_updates and `brew upgrade` leaves it alone. scripts/release-mac.sh
# writes the version and checksum, and its --publish pushes it to
# supercapture/homebrew-tap.
cask "supercapture@alpha" do
  version "0.1.0"
  sha256 "5673119ac5f4b4ec405c142d8f2fac72873337ee7b9834d15292436fb581b9aa"

  url "https://github.com/supercapture/next-releases/releases/download/v#{version}/SuperCapture-Next-#{version}.dmg",
      verified: "github.com/supercapture/next-releases/"
  name "SuperCapture Next"
  desc "Screenshots, recordings, markup and a library of everything you keep"
  homepage "https://supercapture.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SuperCapture Next.app"
  # Not `supercapture`: the released SuperCapture's cask has that name, and
  # the two are installed side by side.
  binary "#{appdir}/SuperCapture Next.app/Contents/MacOS/supercapture", target: "supercapture-alpha"

  # Never the library, nor the database and settings that say what's in it
  # and where it is: those are the user's.
  zap trash: [
    "~/Library/Caches/SuperCapture Next",
    "~/Library/Caches/velopack/SuperCaptureNext",
    "~/Library/Logs/velopack_SuperCaptureNext.log",
    "~/Library/Preferences/io.supercapture.next.plist",
  ]

  caveats <<~EOS
    The command line tool is supercapture-alpha. Try: supercapture-alpha help
    The app updates itself, so brew upgrade leaves it alone.
  EOS
end
