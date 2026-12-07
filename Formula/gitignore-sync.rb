class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.8.0/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "36416f26adf1b6930e4db095c586a1b9e90e2c3e20124cbb283611425b87f801"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.8.0/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "a75ee830f3f56ebdd12f3742de6d62c4398b87335c21d6a65f7d0b8a2a4322a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.8.0/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b9f35113dd17dd8d8c57f13fd9cb423390909dd02d19c68ba8a94a683e77ed1c"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.8.0/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e8dbfcf5379bda38bdeac669cb14e8e96858bccd27fb9c235c3133231bba52e"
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
