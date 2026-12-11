class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.1/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.1"
      sha256 "93447ad75c7432d736a416df9bb339f1ce209ba77512016d46d9ebf870aa868a"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.1/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.1"
      sha256 "658fa295ce38e7b6e5e0733b53c0c097f8c6a24d888e7e2a7f17ba3fa2564cd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.1/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.1"
      sha256 "fd731bad3998165be48d611d2df0cc17113e70bb0da0ccc27737536dfd2c1e4d"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.1/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.1"
      sha256 "07f6fdd896bab81f57359a12084c001608d5e3f464f7f0e7986be84c173e6395"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
