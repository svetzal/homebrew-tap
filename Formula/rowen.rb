# typed: false
# frozen_string_literal: true

class Rowen < Formula
  desc "Look after a Yarbo yard robot through Garthminder"
  homepage "https://github.com/svetzal/homebrew-tap"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/homebrew-tap/releases/download/rowen-v0.1.0/rowen-darwin-arm64.tar.gz"
      sha256 "00abcf181b6c26abb3e2c1747e1c6f6566760c798652e9b7946ca4920987665c"
    end

    on_intel do
      url "https://github.com/svetzal/homebrew-tap/releases/download/rowen-v0.1.0/rowen-darwin-x64.tar.gz"
      sha256 "e7d7062a96f2aafbf31768a278aef17fa16ba6cef046256a342d627f0c0de954"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/homebrew-tap/releases/download/rowen-v0.1.0/rowen-linux-x64.tar.gz"
      sha256 "68e87520caf8dc55ac0250339f2141cbb1d7d3201288e698b9c6192e3c7ed924"
    end
  end

  def install
    bin.install "rowen"
    generate_completions_from_executable(bin/"rowen", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rowen --version")
  end
end
