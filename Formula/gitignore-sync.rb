class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.13.0/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "0c8a3ba077bc8ca4d9c18fb5638108ca139441b17b9dabf9583d401cf50904f5"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.13.0/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "d45274a69d42cb21f41a813405c8a3af0cd586c2325eafe281c7cfbac05b5ad0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.13.0/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "086d48956de8b70029b1776c275ec1176a3cb4aee1ed95713783d37a3534dbf0"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.13.0/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e355045f942b2aa8edbef014432c0fc6bc84b6c165a0d41156e5d4d9a310f531"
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
