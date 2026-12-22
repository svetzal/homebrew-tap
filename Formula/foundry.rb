# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.65.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.65.0/foundry-darwin-arm64.tar.gz"
      sha256 "9d316daea4a72821ae83ae3fec2635a33f68ff6cbd151afdf829a05878c8d87f"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.65.0/foundry-darwin-x64.tar.gz"
      sha256 "d9fd414016c00d24ba53ac57cd1a9f0dc967082fe2f5e0a043445823ec60f0b4"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.65.0/foundry-linux-x64.tar.gz"
      sha256 "36fc9539333dd5ffd142478eb18e5dddde838ecb9608189713b17cb90b8a503e"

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
