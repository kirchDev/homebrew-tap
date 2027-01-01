class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.14.0/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "520618fb55cbde7d2d1e20b80602da41aaa3b4c23f6698756c621b346b8692ed"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.14.0/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "a6544ec2c425be7011e6f76282b12bb865778d43fe3141d3580d2a52334b7170"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.14.0/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8d00416ff474b48d58853f3d6e85f84fb60c4b2a05a2f6dac090be60514fe06a"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.14.0/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d697dfaaffcc20e30b1c192acc5641eb632ae1af1cc4762aedd2d469528a9f04"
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
