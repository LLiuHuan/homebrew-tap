cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6"

  sha256 arm:   "0e6e152b67bffee720bb168b6291bb567e374b0b49c9b4e1f3d0265ef127933a",
         intel: "f4771895d22665765e6418599d927efb00b6b8fc7b62265c212a131e111b7794"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.6/qterm-darwin-#{arch}.zip"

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
