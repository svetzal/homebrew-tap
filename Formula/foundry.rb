# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.67.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.67.0/foundry-darwin-arm64.tar.gz"
      sha256 "8467b8bd22e839c07ad02667dd258e30d8f9feaaac24aa4090121eca73e5ee55"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.67.0/foundry-darwin-x64.tar.gz"
      sha256 "58409a021386bf03fa27691561e5254806e5123600d2712c7c6ae42ad8ce8cc4"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.67.0/foundry-linux-x64.tar.gz"
      sha256 "c444ff9cad8ae3b28eb2dff18b7523e32b85eb141b04bd1b9a2988147e02b6d0"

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
