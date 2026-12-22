# typed: false
# frozen_string_literal: true

class Parite < Formula
  desc "NNTP/Usenet client and NZB search tool with media library management"
  homepage "https://github.com/svetzal/parite-cli"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://s3.ca-central-1.amazonaws.com/parite-releases/v0.24.0/parite-darwin-arm64.tar.gz"
      sha256 "283c66b82cd85949b6468d1ea14d36c03b32f6a574a750441cfbbdf28b9ba1d6"

      def install
        bin.install "parite"
        bin.install "parited"
        bin.install "parite-converterd"
      end
    end

    on_intel do
      url "https://s3.ca-central-1.amazonaws.com/parite-releases/v0.24.0/parite-darwin-x64.tar.gz"
      sha256 "68e7c32c3a5b917288875db5d78a29765b83abbc27474fd58b4887c3d742a1f5"

      def install
        bin.install "parite"
        bin.install "parited"
        bin.install "parite-converterd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://s3.ca-central-1.amazonaws.com/parite-releases/v0.24.0/parite-linux-x64.tar.gz"
      sha256 "1d04dc25f8ee86b95a132272ed9f2db7168217bd1295d55ff9b8da6a7fd7dd1a"

      def install
        bin.install "parite"
        bin.install "parited"
        bin.install "parite-converterd"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parite --version")
    assert_match version.to_s, shell_output("#{bin}/parited --version")
    assert_match version.to_s, shell_output("#{bin}/parite-converterd --version")
  end
end
