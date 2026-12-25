class LaunchctlTui < Formula
  desc "Terminal UI for macOS launchd services"
  homepage "https://github.com/KristijanZic/launchctl-tui"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/KristijanZic/launchctl-tui/releases/download/v0.1.1/launchctl-tui-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "d094785bb5cbd19c4d526f44e410350a0550825469a568c08258ac03c901df01"
    end

    on_intel do
      url "https://github.com/KristijanZic/launchctl-tui/releases/download/v0.1.1/launchctl-tui-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "9b515638b4b094150a7d694e62ad55b143cae46140cf54b91be83214cb0ed842"
    end
  end

  def install
    bin.install "launchctl-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/launchctl-tui --version")
  end
end
