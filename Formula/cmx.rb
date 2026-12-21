# typed: false
# frozen_string_literal: true

class Cmx < Formula
  desc "Package manager for agents and skills across AI coding assistants"
  homepage "https://github.com/svetzal/context-mixer2"
  version "4.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.2.0/cmx-darwin-arm64.tar.gz"
      sha256 "a1522769ad367ef1c9511665758a16b3c4d7c17dd80d1e9ffea76d7adf6b9696"

      def install
        bin.install "cmx"
      end
    end

    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.2.0/cmx-darwin-x64.tar.gz"
      sha256 "2518841f4c4190ba0208dce08060e7bb6d3f864f7cee8d13df25e535ff3b1dde"

      def install
        bin.install "cmx"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.2.0/cmx-linux-x64.tar.gz"
      sha256 "aac6a192638b1a192b56063139400ce5c6a94f8b36cc3640b37838b986531b14"

      def install
        bin.install "cmx"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmx --version")
  end
end
