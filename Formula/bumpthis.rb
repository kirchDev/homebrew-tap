class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.7.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.7.0"
      sha256 "fe0826005abf22757d1b33966f04c26e73b53a00742f15c55e2ed387060f344b"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.7.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.7.0"
      sha256 "86d8468257f0c259cc3b785865e76720b4fa722d12c849c7ac1e7acad858a90d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.7.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.7.0"
      sha256 "2b96e00ae7d23a69aba9c33cd9e11326cc38ee240d8c2dd625ee1de5562cc99c"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.7.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.7.0"
      sha256 "ca685e5ea7b53c969778574d83832b10e67c166178f1113e2663dac9257903f9"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
