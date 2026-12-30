class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.14.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.14.0"
      sha256 "dec2497725a6350d945ad7e67881522c5dcc92ccf623bf5498b18c9c62b98e9f"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.14.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.14.0"
      sha256 "eb60fd1fc03bbb8730019f0737341e3f7af3a85cbbb083c13da0adf9475535bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.14.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.14.0"
      sha256 "e45d4008056f01f42e654697910586771aab0ab64afc031975d46bb3c968c863"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.14.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.14.0"
      sha256 "3559a7c54c7064df2ca3da7916e3c31a5b6d19e2bcd19fcae0aab673a8f7f9bf"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
