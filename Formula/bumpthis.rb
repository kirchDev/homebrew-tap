class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.8/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.8"
      sha256 "1d275cc5fa2dbb0262d5af947e8b0c06256d7c308d928e539a026dc98966385c"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.8/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.8"
      sha256 "4ac7b24efa3991ff14160840c7aac948427551ccac7577941d3eb27e7b01c547"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.8/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.8"
      sha256 "ab606daa6f616487fba0adbf56005b2b8a541f0992ef4be98828dc55d27a602e"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.8/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.8"
      sha256 "adf22904c29c8410bb4e4069c1ee29029b6b95e81e2bdc3a388efea91e11b559"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
