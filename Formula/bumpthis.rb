class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.10.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.10.0"
      sha256 "1c78c1d054b9075d4cb5c59daca3635368a869db1ff5ee59b4db46e7944a1845"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.10.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.10.0"
      sha256 "1a015b12e9f51429d99a7480116fc593384ed09128cd6c167fc3eaacfc6efef5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.10.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.10.0"
      sha256 "f46085b41f8393623c3c6487a79733ed0791cf86ba0f0b8af4d5056f3cc09ca8"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.10.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.10.0"
      sha256 "5f8a685f0c7df34e12f8197c4ff2e51d5c8b9bf1f1534e2ddf16e16628b3c954"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
