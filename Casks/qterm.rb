cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.1"

  sha256 arm:   "b459f64b94e1c054eff92716ca5839dc97f645131736345902f1dfda712a074f",
         intel: "56204ac50973340b3d7d535cf0c0b0b5ff2f5f3fd139eb809341610d84d01e25"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.1/qterm-darwin-#{arch}.zip"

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
