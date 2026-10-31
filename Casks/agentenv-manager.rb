cask "agentenv-manager" do
  arch arm: "arm64", intel: "x64"

  version "0.2.5"
  sha256 arm:   "4ce2deeca31f689a3db9e47160e7ff9824d9d2243621ef3750aa9168f580f9f9",
         intel: "4db7cb01d8fe9f4f927e164cbf926ab417438d4da43db38fba1c925a62883767"

  url "https://github.com/chroming/agentenv-manager/releases/download/v#{version}/AgentEnv-Manager-#{version}-mac-#{arch}-homebrew.dmg"
  name "AgentEnv Manager"
  desc "Manage reusable local AI Agent environments"
  homepage "https://github.com/chroming/agentenv-manager"

  depends_on macos: :monterey

  app "AgentEnv Manager.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/AgentEnv Manager.app"]
  end
end
