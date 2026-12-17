cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"

  sha256 arm:   "837f2270ec26392c6ed45ff41e279cc6788d103f91c4c28950ec51aa5e43fa48",
         intel: "5f6b9632cf72270f3ea87a535af60007c2c8703adb546a1d3184880d5bd54542"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.2.0/qterm-darwin-#{arch}.zip"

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
