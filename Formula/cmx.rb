# typed: false
# frozen_string_literal: true

class Cmx < Formula
  desc "Package manager for agents and skills across AI coding assistants"
  homepage "https://github.com/svetzal/context-mixer2"
  version "4.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.0.0/cmx-darwin-arm64.tar.gz"
      sha256 "b5083e6d8c4f515b4d55db112a9cbd24f76689ffb8d4ddc256347a9ac857ca64"

      def install
        bin.install "cmx"
      end
    end

    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.0.0/cmx-darwin-x64.tar.gz"
      sha256 "25523a992390024533bb71252d2224af4ebf170b027ac92b30a337682aba8ced"

      def install
        bin.install "cmx"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/context-mixer2/releases/download/v4.0.0/cmx-linux-x64.tar.gz"
      sha256 "cce33395db57ba45747ce396dffe1fc74c67a63cd078183ab8a3beffea51fc24"

      def install
        bin.install "cmx"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmx --version")
  end
end
