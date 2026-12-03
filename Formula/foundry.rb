# typed: false
# frozen_string_literal: true

class Foundry < Formula
  desc "Event-driven workflow engine for engineering automation"
  homepage "https://github.com/svetzal/foundry"
  version "0.64.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.0/foundry-darwin-arm64.tar.gz"
      sha256 "340a7f7e6ff2b5e22c5374728a23841af939de9fea6e4ed60c089ef6330d95ee"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end

    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.0/foundry-darwin-x64.tar.gz"
      sha256 "773cce87e8fbea2aae161b27a00d20d41ce49dd8e22dd91f2d20fbb04df85594"

      def install
        bin.install "foundry"
        bin.install "foundryd"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/foundry/releases/download/v0.64.0/foundry-linux-x64.tar.gz"
      sha256 "38e50c5b41cb02486cdceb3239a99b6254da1c3bffc79e268f97312b1ef3cc26"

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
