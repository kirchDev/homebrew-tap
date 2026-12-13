class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.12.1/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "7281e44c5133d7d87f252162e88932fc2337ca4d20857747c2056b43cc741caa"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.12.1/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "b42004a61ae3a05818994f1844f9668fff31461112e9f4c45ff8d64ca1fc3f08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.12.1/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0a6dc7c918ce87b5cd185fa3498ce2f8defcac19f3622019fe476067f4f9cf22"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.12.1/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "777b3c0062233ab9551b0de2b6d6b34190cdd2e17a75f02252d243036266f015"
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
