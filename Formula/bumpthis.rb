class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.4/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.4"
      sha256 "6a651af2e657466519ceeb748d9e3a94cf0585e44743bcab6dc57e4ee7f87352"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.4/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.4"
      sha256 "65b3b421520ac11d47d59b8a2d86a9b13e7d9696006a68d739200dce39d6e0eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.4/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.4"
      sha256 "aa8868dae84c3e0f7de3fb6502b6254498939667dd447cb14060c51f189a1f5d"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.4/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.4"
      sha256 "d18cd03adf8da0916f7f356ae1961d5729d8e49b1b989822c8d8315518a8a522"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
