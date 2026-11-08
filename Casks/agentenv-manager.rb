cask "agentenv-manager" do
  arch arm: "arm64", intel: "x64"

  version "0.2.6"
  sha256 arm:   "b4a7f431b4f98ebccdff689b71a0709d1430b2851409aa783ebb285ebca9c70f",
         intel: "c3c32b30df76021da9877a9e0b4f71f0baa5772615c9b33be1749e015c863a2f"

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
