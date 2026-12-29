class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.13.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.13.0"
      sha256 "90c4f98dc845620c4fc554ca202d89c25b28b8ea64a3ca93771a9cbb2cff6812"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.13.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.13.0"
      sha256 "ca40f504844409f52066557dda067ed6798148d7d6e88c270d3d8f16d4c61f77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.13.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.13.0"
      sha256 "82ead39b0da16afcd13aeb6861ca38a59104912bf14985fdb4e267751ed685b6"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.13.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.13.0"
      sha256 "33bb1bbcf417f62a6f4e18d79b0e607496863f6078ceb6284a89c82c20e473fc"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
