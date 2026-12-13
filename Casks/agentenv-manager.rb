cask "agentenv-manager" do
  arch arm: "arm64", intel: "x64"

  version "0.2.7"
  sha256 arm:   "3d728d285e14b18e4f47d3ed7018f0e6e19e29cb39bc975eba9f8fab05a05433",
         intel: "19284c8df5390287363e91841d9d71d87f14a5e2a47076debb1ebae5a5371064"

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
