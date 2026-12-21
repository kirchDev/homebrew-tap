class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.9.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.9.0"
      sha256 "265728286010ee2ada4539d287ad3314d751918856d4100f050a73d343cf5c1e"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.9.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.9.0"
      sha256 "a5771a32fde08f18a24b92373a8e1528b51c730274f03dfe4aa870c6697245c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.9.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.9.0"
      sha256 "4d4608ab1a7b77a3ea4ab9e9cf8547d4aee8d8d2583eb5dbd229f7094651c7aa"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.9.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.9.0"
      sha256 "6e974dea95075dfddcc6cbada444434d9a95693950df7b43dec3ef2295b81044"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
