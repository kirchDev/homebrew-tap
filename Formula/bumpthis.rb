class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.2/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.2"
      sha256 "c711b1f0a807c98fac1fa2459d28e9232add061b5d3c389cc2121cc2e012a09d"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.2/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.2"
      sha256 "c8949f5808894c60f7e03f9af098a90cbb856e50610926736161bba8c212cfb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.2/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.2"
      sha256 "bf8738ed99ce799a4700d593c0d66948643b18caae1758c7de616db729f3fcd0"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.2/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.2"
      sha256 "bc94b48d5c1bf02b81b3d84565ca7129d98136d9ec401aff7ef2eecbc9910b76"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
