# Homebrew Tap formula for otd-rotation-sync.
#
# Location: Formula/otd-rotation-sync.rb in mackenzietsai/homebrew-tap
# Install with: brew install mackenzietsai/tap/otd-rotation-sync
#
# v0.1.0 ships an Apple Silicon (arm64) binary only. The Intel
# (x86_64-apple-darwin) tarball is pending CI, so no on_intel block is
# declared yet — add one once that asset exists in a GitHub Release.

class OtdRotationSync < Formula
  desc "Keep OpenTabletDriver display, tablet, and rotation settings synced with macOS displays"
  homepage "https://github.com/mackenzietsai/otd-rotation-sync"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/mackenzietsai/otd-rotation-sync/releases/download/v#{version}/otd-rotation-sync-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "f64f1604f2bf9cf3ba6e62adf4234604981daa396621811a260085c323dc72ce"
    end
  end

  def install
    bin.install "otd-rotation-sync"
  end

  def caveats
    <<~EOS
      otd-rotation-sync drives OpenTabletDriver.Console and expects OpenTabletDriver.app
      at /Applications/OpenTabletDriver.app. OpenTabletDriver.Daemon must be running for
      a sync to apply. The tablet is currently fixed to the Huion Kamvas Pro 24 (4K).
    EOS
  end

  test do
    # `--once` talks to a live OpenTabletDriver daemon and rewrites its saved settings,
    # so the test only checks that the release binary was installed and is executable.
    assert_path_exists bin/"otd-rotation-sync"
    assert_predicate bin/"otd-rotation-sync", :executable?
  end
end
