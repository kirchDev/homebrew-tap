class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.16.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.16.0"
      sha256 "6e864173942239a2f6f60f69d184e971cb16cc323635d1b2f78778469aef358b"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.16.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.16.0"
      sha256 "5a4b4d36eb86fe58108ef20b6f55f876b9273938a82cd388911c90b0d02129ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.16.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.16.0"
      sha256 "47ec47c6e3003dce4616804ca74f3cd15b859f628036ee0821a50ec747403738"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.16.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.16.0"
      sha256 "f459452c6dd48d7586aa5fcb0b4754027dc8e1c26c906340a2844aa89b5a6bef"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
