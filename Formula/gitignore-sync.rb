class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.10.1/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "5803505c99aacc24c4926e8fd3ba322161f7db6abd6c3c595c712faef62ecf1c"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.10.1/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "d7abca220c95c84e646b1bb8fe98cfe2b4aaae78eef512161666305f98376ecc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.10.1/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3018046416c9535e1527e59581ef8302512b14c4ef71d07961e6cbb0291faa9d"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.10.1/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "34d77434af3c14c90f2283604b9b1b39bee04a53d17b1ac006f3c9728a89e687"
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
