class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.0"
      sha256 "0dca027443a4125107fdae6a87a3a820c9404579c6fb6f57ef9c5368a14e5219"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.0"
      sha256 "c2dfbf79c652340eee3a9ca21167b6f3e500e554b3a6d165c814274a178af03a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.0"
      sha256 "8ce0774bf037549b1bedc3db391a73a45f9be1d0cfc905dbe5b8b044a5288729"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.0"
      sha256 "437de115d120fbb80be2d5509d5a2ec903efdb8f5083a584bc7ae6a505275c68"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
