cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.2"

  sha256 arm:   "9c94261c3e626f14fd7f2624d6305f69f0dd45dfe5814d4416b208591993879b",
         intel: "31bcab9a805d5cc4274042845ec895ce84715f0d412a916ec744c9e5aedfdafb"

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
