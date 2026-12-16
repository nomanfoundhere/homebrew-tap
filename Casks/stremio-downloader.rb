cask "stremio-downloader" do
  version "3.3"
  sha256 "694111fa4ed5ba15a14ddccb66a065ed46db0ebc1f099fcb764c2883a68f3a76"

  url "https://github.com/nomanfoundhere/stremio-downloader-menu-bar/releases/download/v#{version}/StremioDownloader-#{version}.zip"
  name "Stremio Downloader"
  desc "Menu bar app that downloads the stream playing in Stremio via Surge or a built-in downloader"
  homepage "https://github.com/nomanfoundhere/stremio-downloader-menu-bar"

  depends_on macos: :ventura

  app "Stremio Downloader.app"

  caveats <<~EOS
    Stremio Downloader is ad-hoc signed but not notarized by Apple.
    After installing or upgrading, allow it on first launch (right-click → Open),
    or clear the quarantine attribute:
      xattr -dr com.apple.quarantine "/Applications/Stremio Downloader.app"
  EOS
end
