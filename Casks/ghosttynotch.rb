cask "ghosttynotch" do
  version "0.2.0"
  sha256 "f3ac9366bfd0eee7c3f9cacca1f471f3da381099f0e270712717dd5349d66376"

  url "https://github.com/massan71/GhosttyNotch/releases/download/v#{version}/GhosttyNotch-#{version}.zip"
  name "GhosttyNotch"
  desc "Ghostty companion that drops its quick terminal out of the notch"
  homepage "https://github.com/massan71/GhosttyNotch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "GhosttyNotch.app"

  uninstall quit: "net.sangalli.ghosttynotch"

  zap trash: [
    "~/.config/ghosttynotch",
    "~/Library/Application Support/GhosttyNotch",
  ]

  caveats <<~EOS
    Serve Ghostty 1.4 o successivo.

    GhosttyNotch non è notarizzato da Apple: al primo avvio macOS lo blocca.
    Sbloccalo da Impostazioni di Sistema → Privacy e sicurezza → "Apri comunque", oppure:
      xattr -dr com.apple.quarantine #{appdir}/GhosttyNotch.app
  EOS
end
