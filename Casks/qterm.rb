cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.3"

  sha256 arm:   "2c04d6f396d8ca35e9677777b8b36f2d16671e2d20c26af43faa98532f76a5a0",
         intel: "ce688daae2352f19f02b0d5e0b0e2872b63b06da5cd8cd3f6fc18086c1f2078a"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.3/qterm-darwin-#{arch}.zip"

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
