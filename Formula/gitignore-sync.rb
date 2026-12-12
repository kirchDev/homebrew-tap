class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.2/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "79ff18d122236b8788d5b12f1ab82945298140782ca94c28507591522a7c5dca"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.2/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "d5d53616e00e74dbceeab169e509495c8fbd8184dd6a75ddcfd0dbcc40b62537"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.2/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a5a0a060eae1418c557a0bd5135fa0b013074bddfad03368c041a38f335fe617"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.2/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "303ffeb997356a1355ecc1869bb54c14ad97fd76a8247d0d609f9db2766f3acc"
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
