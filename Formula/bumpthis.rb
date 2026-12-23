class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.12.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.12.0"
      sha256 "1503e196e33fd6b28f299397d0f2a8e7ddc426ba347b2f028351685d1170f2ce"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.12.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.12.0"
      sha256 "f04d78bd0af0532143cae35329142e768141ed15783579fdf6b6fbdb62dbc1ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.12.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.12.0"
      sha256 "ddf7857896fef65e3654978a92838c422c1ee3601e7e63f7a37318fc0ba472aa"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.12.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.12.0"
      sha256 "2c0a46f2d015f0240b78c27d1708829ffd702634cce1b4aca300eb72c2bd79a0"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
