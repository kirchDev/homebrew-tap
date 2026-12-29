class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.13.1/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.13.1"
      sha256 "00810c329c6975ed3e85858e5e3ef3fb410e74ca3225742a2f9624b5ebe3ba2b"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.13.1/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.13.1"
      sha256 "960c5ba33fe19c51ff96f9f9cee6359e3d11220b363d681470791079b3867376"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.13.1/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.13.1"
      sha256 "9e5f06f0a221041cd5fc92a237570a6093ede9a8c74515a6f92395ab8b20f6d6"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.13.1/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.13.1"
      sha256 "efb68f169c9d5e21299097788787a00bd525e536fce752b15a3bd8ff85094c7b"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
