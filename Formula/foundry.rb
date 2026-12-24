# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.68.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.68.0/foundry-darwin-arm64.tar.gz"
      sha256 "b2062910567d3a7dbea7b5bc69325314ad95f31ea77ab53e68aa576b166fe983"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.68.0/foundry-darwin-x64.tar.gz"
      sha256 "1f0036af4379eb6771a5872f25e319a3329a0fb90f08ac5a36d6606363e8b215"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.68.0/foundry-linux-x64.tar.gz"
      sha256 "e7284695fa78ed51586021a5f1e6716599f60566695908918ac39882260b6921"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/foundry --version")
  end
end
