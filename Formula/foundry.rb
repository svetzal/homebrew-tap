# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.70.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.70.0/foundry-darwin-arm64.tar.gz"
      sha256 "27c1086ad98a276c3a57260c7f3af231867d544363e0177a70c497cb52ba51a0"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.70.0/foundry-darwin-x64.tar.gz"
      sha256 "2f72856a6a74c97c6e79e43f30e14d225544c4035aa5083b83bac4eb7754d6c8"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.70.0/foundry-linux-x64.tar.gz"
      sha256 "c2549e321d03c3b73f14ad2e85be7931f70f92f21bdabac982d56caf15bb74f5"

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
