cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7"

  sha256 arm:   "2cc264fb04aff15132ba62e0137f4bcaf6b891dde38d8e7d3ed71c1f3f7cac28",
         intel: "8318e0fa80880f87d354c133f2e1b3a0832546ada57fa4e0a3ec9974bb66e0a8"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.7/qterm-darwin-#{arch}.zip"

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
