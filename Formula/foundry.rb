# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.64.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.1/foundry-darwin-arm64.tar.gz"
      sha256 "15c7b3b0262afad93b68898209aff9e4d2441a5d5e4b319ab9772ccdf855b613"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.1/foundry-darwin-x64.tar.gz"
      sha256 "dde8a12a9d5d7dc9b02f61bf0d09f46cc02fd15b32a3fabda712f9ac01a0d137"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.1/foundry-linux-x64.tar.gz"
      sha256 "4d3cb7218b422ef286d7317457d8d576f84384a471801032d01760e6d272637b"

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
