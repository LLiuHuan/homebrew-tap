cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.2"

  sha256 arm:   "783c0dacc7752152359ec8df9f23a06d902d8b3cfba79ed93897aac38b3fb683",
         intel: "178a8df5a41c24142aa20bf57555267b6dc1409a006223c76c568a5a44108cba"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.2/qterm-darwin-#{arch}.zip"

  name "Qterm"
  desc "Cross-platform terminal and remote desktop client"
  homepage "https://github.com/LLiuHuan/Qterm"

  depends_on macos: :monterey

  app "Qterm.app"

  caveats do
    <<~EOS
      This Qterm release uses a free ad-hoc code signature and is not notarized by Apple.
      macOS may require allowing Qterm in System Settings > Privacy & Security after installation.
    EOS
  end
end
