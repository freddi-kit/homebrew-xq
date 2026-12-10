# The Homebrew formula of xq, filled in by .github/workflows/release.yml and attached to each release as xq.rb.
# It goes to Formula/xq.rb of the tap freddi-kit/homebrew-xq (see scripts/update-tap.sh).
class Xq < Formula
  desc "Build queue and simulator lender for xcodebuild on one Mac"
  homepage "https://github.com/freddi-kit/xq"
  url "https://github.com/freddi-kit/xq/releases/download/v0.7.0/xq-0.7.0-macos-arm64.tar.gz"
  version "0.7.0"
  sha256 "4273531f47dcba8a34b134a7118b10828d072b8149d98010cd46010b1c74919e"
  license "MIT"

  # Poured as a bottle, so installing needs no compiler; the binaries need Apple silicon and macOS 14 or later
  bottle do
    root_url "https://github.com/freddi-kit/xq/releases/download/v0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "2ca521b4832ae49c09450230d3a111281ff7f6423a5d0461a236516fa984b7fd"
  end
  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "bin/xq", "bin/xq-menu"
    (share/"xq").install "share/xq/policies"
  end

  service do
    run opt_bin/"xq-menu"
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start the menu bar app now and at login:
        brew services start freddi-kit/xq/xq
      After brew upgrade freddi-kit/xq/xq, restart it with brew services restart freddi-kit/xq/xq, and restart
      the xq MCP server in your coding agent (in Claude Code: /mcp).
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/xq --version").strip
    assert_match "[bundled]", shell_output("#{bin}/xq policy list")
  end
end
