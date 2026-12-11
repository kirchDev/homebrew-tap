class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.0/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "b815313e10e92893351ce867c85553f9cdace850aa5a7c10deb734f224c11f02"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.0/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "143a96e6a216daab5786888d092271bee48b04e92c20b585fb71ad763d2e1cf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.0/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0d0b8f45501afcc313364fc7dad0639fd3418bdf2040a1cacfd246041044b107"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.11.0/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2539604d27908b11ce2989fcba0e128bb5a832d8f52da18a5bc43153d36244a2"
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
