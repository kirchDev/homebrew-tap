class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.5.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.5.0"
      sha256 "504c94b23f9134dde90eb8fb05949d6a699ecf6836b8aa3ee1a5b8a43d97ae29"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.5.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.5.0"
      sha256 "91dfc47fc38a8040c60ac98f9b1abb5eb75783a2f9cdd0f4f3d88a2a7a5d9355"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.5.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.5.0"
      sha256 "512cc1ce6ed459096dd53efe011717967271bfbc9bfea6b2e020de544121e421"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.5.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.5.0"
      sha256 "68078f57d5a7c2e79109cf7469396b9f2fe922494caaad74f26af4da136095a9"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
