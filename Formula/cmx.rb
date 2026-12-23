# typed: false
# frozen_string_literal: true

class Cmx < Formula
  desc "Package manager for agents and skills across AI coding assistants"
  homepage "https://github.com/svetzal/context-mixer2"
  version "4.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.2.1/cmx-darwin-arm64.tar.gz"
      sha256 "877ef4f1d7a812d4ba14f44f6fe147e230347e9f4f70ccf115642003afd8f61f"

      def install
        bin.install "cmx"
      end
    end

    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.2.1/cmx-darwin-x64.tar.gz"
      sha256 "51bcc84872f6bb68414d4e505b9d4abda392b21ceccef46a2bab1a9a1a38f160"

      def install
        bin.install "cmx"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.2.1/cmx-linux-x64.tar.gz"
      sha256 "ceb96a8b0d848925174915101564b87f1bd3c0c4123e70975701c0afc04951b4"

      def install
        bin.install "cmx"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmx --version")
  end
end
