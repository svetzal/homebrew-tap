# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.66.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.66.0/foundry-darwin-arm64.tar.gz"
      sha256 "adced16518fd10c203b901138fa94c48791fb50be7770122622348ad28156cfd"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.66.0/foundry-darwin-x64.tar.gz"
      sha256 "290de4202822d492ce8dbf8b3820f4e0d7761f2a5c8422a631f5e17f7b033630"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.66.0/foundry-linux-x64.tar.gz"
      sha256 "920fda53347ffbdb136bdf97e88a2d06a31c03b48b5b4b9cccbb7f80b6bc1f72"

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
