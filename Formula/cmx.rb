# typed: false
# frozen_string_literal: true

class Cmx < Formula
  desc "Package manager, intent materializer, and verifier for curated agentic context — agents, skills, and plugins"
  homepage "https://github.com/svetzal/context-mixer2"
  version "3.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/context-mixer2/releases/download/v3.4.1/cmx-darwin-arm64.tar.gz"
      sha256 "5f1d031408057df14d7507c3edcf36c39337a5fb7a500541d1c632ecdb1021fd"

      def install
        bin.install "cmx"
        bin.install "cmf"
        bin.install "cmv"
      end
    end

    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v3.4.1/cmx-darwin-x64.tar.gz"
      sha256 "f241bec5d38b9ccc034812e2217ca108732d2fdd7e4f15227e6768c754d33d81"

      def install
        bin.install "cmx"
        bin.install "cmf"
        bin.install "cmv"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v3.4.1/cmx-linux-x64.tar.gz"
      sha256 "8a47a99a0125a75e60fd491585dbb910b6075a6a5e2b0d10e2830ce627deec43"

      def install
        bin.install "cmx"
        bin.install "cmf"
        bin.install "cmv"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmx --version")
    assert_match version.to_s, shell_output("#{bin}/cmf --version")
    assert_match version.to_s, shell_output("#{bin}/cmv --version")
  end
end
