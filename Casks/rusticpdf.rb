cask "rusticpdf" do
  version "0.4.0"
  sha256 "6385cc715e8e4abeb22b35b256f09a5584e06d467a5d9626a798494c346c46e2"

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
