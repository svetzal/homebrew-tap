# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.64.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.2/foundry-darwin-arm64.tar.gz"
      sha256 "948efd5a6ff2ec8a8e338b92ada0736c99eb351ae3fe45e0eeaac053084c0d57"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.2/foundry-darwin-x64.tar.gz"
      sha256 "8b609893b9dd08b1bae722fe01b9b4108873d03c83ea7563967fd80990961e6f"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.2/foundry-linux-x64.tar.gz"
      sha256 "c495ca58f123423a54ab2520eea4a4560d65aac833f4ddc92f6a025e1762dcf2"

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
