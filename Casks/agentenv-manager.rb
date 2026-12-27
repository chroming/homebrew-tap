cask "agentenv-manager" do
  arch arm: "arm64", intel: "x64"

  version "0.2.8"
  sha256 arm:   "e56dbed94526a85ab706afc04cb703dc9ce4acb33341458dc83db35dbc3e91b0",
         intel: "24e6d4a6cda99d9620d7c595e86467654b602d1cd5ae314b63a2a68b147c52f7"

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
