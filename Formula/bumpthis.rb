class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.5/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.5"
      sha256 "623dc6d303592db3bcbb76afc534de138ffa90393e135c932cb5df6f89ca04c0"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.5/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.5"
      sha256 "8028c4dffa00e38f734a7a015525f0f283951e1fc29e8aaaab0eff1ba14d696b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.5/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.5"
      sha256 "d7dcc5a62b5f3b00ce888090e4d2da6dbf016d4c5907c5715ca2d80899ede1f6"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.5/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.5"
      sha256 "094c9f245da3d99a4f275f1ca36ea663661176c9498cb1f46cb02c70d8793f8b"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
