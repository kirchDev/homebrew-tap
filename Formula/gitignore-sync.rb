class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.10.0/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "b605ff7b1492eb180032bad1e2d6c387178259b80397513656225037dca2a85a"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.10.0/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "5bf3394d533b35621dfaaf51a760875739fd6cc25f3b8d747c04cddb07df2fff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.10.0/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "755d5a5812e126dc03d1620f78d5f2a7d26e8b4993c12156bad589400e946957"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.10.0/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d33b3dc1cf60450ef50881a3f9303fc8b61d26d5dff862d24f8ccf0081ecd63"
    end
  end

  def install
    bin.install "gitignore-sync"
    bin.install_symlink "gitignore-sync" => "gis"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/gitignore-sync --version").strip

    system bin/"gis", "init", "--stacks=core,node"
    assert_match "node_modules", (testpath/".gitignore").read
    system bin/"gitignore-sync", "check"
  end
end
