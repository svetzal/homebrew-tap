# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.71.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.71.0/foundry-darwin-arm64.tar.gz"
      sha256 "e934bcc9b8a59043b0583806dfdb31c449dfe0d06417e279c7784ab7ccaef5bf"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.71.0/foundry-darwin-x64.tar.gz"
      sha256 "6e8468afc07ef6070dc6ed22ad207c6e29556b758b3f177b266e8fdb1105d64b"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.71.0/foundry-linux-x64.tar.gz"
      sha256 "e9a92c5056342ee5b68f375313dd3d70e42746b4da1306e2d983137dd16cf6a0"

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
