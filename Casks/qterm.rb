cask "qterm" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5"

  sha256 arm:   "a9a1d218a42d5b29ff5f337a4d8e3143a86e75feb6ba3df921b297dbc1955946",
         intel: "0a27933b21ea307d605dfd40bb4b053949fbc937fffb8310036ad5b950e14587"

  url "https://github.com/LLiuHuan/Qterm/releases/download/v0.1.5/qterm-darwin-#{arch}.zip"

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
