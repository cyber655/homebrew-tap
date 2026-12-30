cask "rusticpdf" do
  version "1.2.0"
  sha256 "5d3ceec3d264954f0f6708743ec460f27efa43929f643d049d79013c38f75629"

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
