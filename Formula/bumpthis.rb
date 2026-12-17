class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.8.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.8.0"
      sha256 "df36efd113e036ab82d2892d6e1460401ffb8923e25e55d3024a02ce34b8f541"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.8.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.8.0"
      sha256 "26c6596c7891e17417537ada17634192dfa3cc4f0df903a9ebe9041e3a0e53a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.8.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.8.0"
      sha256 "082f3f7ab8e1c2809f462dc509318c5a1755ee4557c415673f6e9df1de1bb35a"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.8.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.8.0"
      sha256 "4fb5c0878722dcb3ff1ba90282f87107437eb07e6f847c1ee677dd4a262ccca4"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
