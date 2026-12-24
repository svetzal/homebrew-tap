# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.69.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.69.0/foundry-darwin-arm64.tar.gz"
      sha256 "48fc9b958b2f08853fbc51c286be1ed4ee8724e0a171e5adc15ea9e6768a633b"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.69.0/foundry-darwin-x64.tar.gz"
      sha256 "40ae546dd32e33c14dde974db4bc9d7878ae0f07303dcf729d8fd59999334669"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.69.0/foundry-linux-x64.tar.gz"
      sha256 "e825a4a842f9b7e75113fdea10d549ea40e93f6badc1eba192f495a9d0ad1104"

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
