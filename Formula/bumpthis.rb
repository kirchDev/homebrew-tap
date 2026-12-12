class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.6/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.6"
      sha256 "446696de3cf6be404c4a0be7d73050ce6557c9cf52de130e6644185e8f972e17"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.6/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.6"
      sha256 "4b7a9e1c4b22051d35c1d5eb3d568d836610cf0f79994f27f7829da5d68e7f52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.6/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.6"
      sha256 "5a057acaa9f11e7f0ae4f21ce963c5f82ccdef865edae325865a198448d6e88e"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.6/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.6"
      sha256 "a00428b7382d74806b0cd4a45a520f6f1eb1c5f1d0d5669da6b5415c685800e9"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
