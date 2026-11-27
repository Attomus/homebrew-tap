cask "rationbook" do
  version "0.1.3,6"
  sha256 "222c8d5a4ec7a9088d20dae7ac0e5c396b77f8002d17eab243eef30204094d2e"

  url "https://github.com/attomus/rationbook/releases/download/v#{version.before_comma}/Rationbook-#{version.before_comma}.zip"
  name "Rationbook"
  desc "Local Codex and Claude capacity monitor"
  homepage "https://github.com/attomus/rationbook"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Rationbook.app"

  caveats <<~EOS
    Before removing Rationbook, remove its optional Claude feed and CLI
    using the app or rationbook uninstall.
  EOS
end
