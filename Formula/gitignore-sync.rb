class GitignoreSync < Formula
  desc "Keep the managed part of a .gitignore up to date"
  homepage "https://github.com/kirchDev/gitignore-sync"
  license "MIT"

  # The gitignore-sync release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.9.0/gitignore-sync-aarch64-apple-darwin.tar.gz"
      sha256 "f92461d87f2fa601e270e54bf83a3e37d69b3e715505d8474e2022fcbcc3c15b"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.9.0/gitignore-sync-x86_64-apple-darwin.tar.gz"
      sha256 "3db816c2daf180854af312a95d9a1c1af3ccebe668b02ce6500734578e593584"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.9.0/gitignore-sync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "110587e9db0da4e3a368a4291b74a4abe076f4d9e414d33ed605b09a2eb7fc66"
    end
    on_intel do
      url "https://github.com/kirchDev/gitignore-sync/releases/download/v0.9.0/gitignore-sync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4006cc63f58953e0230ca60090affb1835808a2231a5ad8d2dedcd0cd006190d"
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
