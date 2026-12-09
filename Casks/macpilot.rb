cask "macpilot-voice" do
  version "1.0.0"
  sha256 "31264ff015a92f1e3764bb694696f30c97d3378e91434f6eba412665659d25a9"

  url "https://github.com/No1-design/homebrew-macpilot/releases/download/v#{version}/MacPilot.zip"
  name "MacPilot"
  desc "Voice-controlled Mac locking and restart assistant"
  homepage "https://github.com/No1-design/homebrew-macpilot"

  app "MacPilot.app"
end
