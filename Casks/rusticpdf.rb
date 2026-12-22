cask "rusticpdf" do
  version "0.2.0"
  sha256 "a173565cd0486cda81a4b62889948c1fd5532e380e0856e4d94759e2935ff6a8"

  url "https://github.com/cyber655/rusticpdf/releases/download/v#{version}/RusticPDF-#{version}-macos-arm64.dmg"
  name "RusticPDF"
  desc "Simple, lightweight PDF editor"
  homepage "https://github.com/cyber655/rusticpdf"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "RusticPDF.app"

  # The app is not signed by Apple, so macOS would block it while it is marked
  # as downloaded.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/RusticPDF.app"]
  end

  zap trash: "~/Library/Application Support/RusticPDF"
end
