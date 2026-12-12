class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.12.0/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "170aef42982274e7e2ebeb99f4234e830e7494561b3ec5bff1be3a685a094d8a"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.12.0/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "d50cde2a7b3c7ddc79e691f76f9c2b9315fe99b90fb3ce974c9961cf50f32a21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.12.0/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8a2f3ecdd2af5bc7e4289a40de0422904a2fbd1435664424f6a0323b445f8037"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.12.0/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41d23bd58eec30174b397751fcefb45b30feb17a0cf171442659dc647f358488"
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
