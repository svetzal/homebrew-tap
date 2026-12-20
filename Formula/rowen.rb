# typed: false
# frozen_string_literal: true

class Rowen < Formula
  desc "Look after a Yarbo yard robot through Garthminder"
  homepage "https://github.com/svetzal/homebrew-tap"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/svetzal/homebrew-tap/releases/download/rowen-v0.2.0/rowen-darwin-arm64.tar.gz"
      sha256 "b1cf669a779cedf2d6dbba80ead82b1502cfdcf3477733274cf2d1db7c99dbed"
    end

    on_intel do
      url "https://github.com/svetzal/homebrew-tap/releases/download/rowen-v0.2.0/rowen-darwin-x64.tar.gz"
      sha256 "c7fd6f48667c5271e012a5450bb92110ce0e4844282022a4f70957c3866d49cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/svetzal/homebrew-tap/releases/download/rowen-v0.2.0/rowen-linux-x64.tar.gz"
      sha256 "78867c0ddc3df4765e04b3d2550d324f28c8252336946103a457bbde93dcc079"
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
