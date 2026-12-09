# typed: false
# frozen_string_literal: true

class Microgentic < Formula
  desc "Adaptive coding agent optimized for small models"
  homepage "https://github.com/svetzal/microgentic"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/svetzal/microgentic/releases/download/v0.11.0/microgentic-darwin-arm64.tar.gz"
      sha256 "53da80d4a1519d08b2f368276450f35ddeb656de771a14737db56ead27dcdf6f"
    end

    on_intel do
      url "https://github.com/svetzal/microgentic/releases/download/v0.11.0/microgentic-darwin-x64.tar.gz"
      sha256 "e339736d84b1a1ae46bbfa398d1a9ae20d30d4be853ba3b69a57078bc197a2aa"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/svetzal/microgentic/releases/download/v0.11.0/microgentic-linux-x64.tar.gz"
      sha256 "f5445276387b7605d094478a81db0607054e3faf6e889700bf7aece5d2257723"
    end
  end

  def install
    bin.install "microgentic", "adaptive-agent-harness"
    pkgshare.install "release.json"
  end

  test do
    assert_match "microgentic #{version}", shell_output("#{bin}/microgentic --version")
    assert_match "benchmark", shell_output("#{bin}/microgentic --help")
    assert_match version.to_s, (pkgshare/"release.json").read
    output = shell_output("#{bin}/microgentic setup --provider ollama --model test-model " \
                          "--reasoning-effort default --json")
    assert_match '"provider": "ollama"', output
    assert_match '"applied": false', output
  end
end
