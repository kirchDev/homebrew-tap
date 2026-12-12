class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.1/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "e88988521cd9bee03b7f7cd34af6937fa13c2664f4c2b72e31e09113af822ce8"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.1/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "1d7807e17ef13c3b7e71715000a2c7d8913c01503ec80091f808c92e06a8606e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.1/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1de5dd72be6b33717eb79e4fa04f46e8fac2b552d86792c5e00f84f5bd80a4ea"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.1/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "917f6c27dfbc52af291412e73096e663ddecdb8f4dfb2084d27446e0e600f545"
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
