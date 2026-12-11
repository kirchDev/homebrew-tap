class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.3/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.3"
      sha256 "43bd436c56441b807e587bc870f2fcd6a20c24e06e208150641aedd6f7a3660c"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.3/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.3"
      sha256 "4e7ae9c00783dfc84c0eab2aa1114e9838e92e7f39c5032fde4408bf10e6ff65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.3/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.3"
      sha256 "07c019106ce9f52ea1add0c16b6c911c0d903a9848573a860dbdd786cdd462dd"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.3/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.3"
      sha256 "2804bceff94a9de7900628b7a63caec0d889c8342731172eeb7ffd6e0a54b6c4"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
