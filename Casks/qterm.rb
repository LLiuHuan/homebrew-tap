cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.4"

  sha256 arm:   "8e6fab30d341e5f65588deee84b690f3a977ba68a0d9b7486668384a1f5645d3",
         intel: "19d6896a392359f693385a20f33042c4cd98cdbeec4adeb78cc8d40f783edaa5"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.4/qterm-darwin-#{arch}.zip"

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
