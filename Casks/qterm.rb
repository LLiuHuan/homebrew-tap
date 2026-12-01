cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"

  sha256 arm:   "fa168645199dc5c7af95bba17c9437ed95c563643957ffc5d68dc9421204c123",
         intel: "6b4a49f06b7a37251918739be4aff076797089e4b4f795afca251e9155413a0b"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.0/qterm-darwin-#{arch}.zip"

  name "Qterm"
  desc "Cross-platform terminal and remote desktop client"
  homepage "https://github.com/LLiuHuan/Qterm"

  depends_on macos: :monterey

  app "qterm.app"

  caveats do
    <<~EOS
      This Qterm release uses a free ad-hoc code signature and is not notarized by Apple.
      macOS may require allowing Qterm in System Settings > Privacy & Security after installation.
    EOS
  end
end
