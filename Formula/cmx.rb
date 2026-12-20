# typed: false
# frozen_string_literal: true

class Cmx < Formula
  desc "Package manager for agents and skills across AI coding assistants"
  homepage "https://github.com/svetzal/context-mixer2"
  version "4.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.1.0/cmx-darwin-arm64.tar.gz"
      sha256 "b82f4f6607ba3672ff20b8caec6f9f242853547bd5874a5deaa8cacab0355f47"

      def install
        bin.install "cmx"
      end
    end

    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.1.0/cmx-darwin-x64.tar.gz"
      sha256 "832a75c943de87da6f204f76a2e2b429683285d80d28edecf8037f9543592955"

      def install
        bin.install "cmx"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.1.0/cmx-linux-x64.tar.gz"
      sha256 "457bbf8212c453578c3eca5c853fa823f39271b8a7a9016ce36a0119e1c65d2e"

      def install
        bin.install "cmx"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmx --version")
  end
end
