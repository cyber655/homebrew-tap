cask "rusticpdf" do
  version "0.6.2"
  sha256 "4eabd87450f233ca04072de1475dc5e84ec9237b61843972ab0ce809bc8b9d78"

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
