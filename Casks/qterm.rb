cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.9"

  sha256 arm:   "2666f3c39aeed2fe6f87038a32c7737b703b1a95dfb484f494712da10aa4b63d",
         intel: "4a9ba31c1f79d0449cb3f3adca16edadf526d92a18a1e907c391f0f5a03bf95e"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.9/qterm-darwin-#{arch}.zip"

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
