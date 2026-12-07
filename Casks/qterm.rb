cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8"

  sha256 arm:   "a7ecfa8318b420e79e438e20cb5182857d1c140777e3d7c36f91d7119c6f92f6",
         intel: "80f165906cc6047253ca4ff4ddde4d10be0f55fe42945fee4472a86d01e414ee"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.8/qterm-darwin-#{arch}.zip"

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
