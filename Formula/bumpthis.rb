class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.7/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.6.7"
      sha256 "f55202825111a0cda9be1600db8609b2e5e6ab9d01c442af43f79f1b839b7651"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.7/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.6.7"
      sha256 "4b34d576330337f1e765a2a631cd8e6264cb7bb43e8da59725a73987ee779a21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.7/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.6.7"
      sha256 "7a5a1cd9a065df9d3bbae48a4393fecb7150b5982cf7af819b17565c58828553"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.6.7/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.6.7"
      sha256 "751e29fa4bdb33896b773fba0dcfafc4151be287e4bfdddfa4ec6db0a2c678b4"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
