class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.15.1/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.15.1"
      sha256 "3f3abf77dd0ad5cc0e43134474e8a8974da711439ed393c43bca01ba4f134928"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.15.1/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.15.1"
      sha256 "8d0f91edaded9fd00571c23edc51fb8b38ee16b0d7f1a587f49ce97019137086"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.15.1/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.15.1"
      sha256 "6d255373894e26c303668c129b581366fb9d3419f5994469aee447da54f0edab"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.15.1/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.15.1"
      sha256 "11e1f75340890a0c93245fd1d8439fce9a95f1f91ddbb54058eb482a9d69521f"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
