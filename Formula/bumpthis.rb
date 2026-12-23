class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.11.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.11.0"
      sha256 "1590e802ab1108d8216016d29c29fc6635a3adc05ae703fbcfb0ee7834b32586"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.11.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.11.0"
      sha256 "10ccb2b83d19005e51158e52b684bf0699e623985bef9f60893e8e166e689556"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.11.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.11.0"
      sha256 "6c6352de12ae3bcf36a43a940f5866dda9a5ae0544e5f37a7fa78277b7ce587f"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.11.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.11.0"
      sha256 "5eb789bf1790bf37bd6559845a1ccba5752fefddc287597fbd657b2810fe7d6c"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
