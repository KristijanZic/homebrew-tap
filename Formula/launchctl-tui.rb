class LaunchctlTui < Formula
  desc "Terminal UI for macOS launchd services"
  homepage "https://github.com/KristijanZic/launchctl-tui"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/KristijanZic/launchctl-tui/releases/download/v0.1.0/launchctl-tui-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "e429c20cf5d4443aa7092efc2a132d208caeeb4747c814af6182c29122bad716"
    end

    on_intel do
      url "https://github.com/KristijanZic/launchctl-tui/releases/download/v0.1.0/launchctl-tui-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "b2d0bf4a8264e5bad57ed9f606fa7e3b8d0ddff8eda408d64e83d11a00d9b05e"
    end
  end

  def install
    bin.install "launchctl-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/launchctl-tui --version")
  end
end
