class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.21.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "a80813492bbe138e50177e3e6a6fb9257b88983283af219402621cea6b080de6"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.21.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "3e927ea4f1c48883d06380de576bbad926d329ee09595555e7ffeef918cc80b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.21.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5037f8846bca114b9123e81a434637e4d08240511080c019dc5f3967d27e11a9"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.21.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b3c1a35f52ad21ba5c5920498d596e1d49af812039ab7887c5a470c5334a276"
    end
  end

  def install
    bin.install "forgemap"
    # The zsh script registers itself when sourced and cannot be autoloaded.
    generate_completions_from_executable(bin/"forgemap", "completion", shells: [:bash, :fish])
  end

  def caveats
    <<~EOS
      `forgemap cd` and zsh completion need the shell integration:
        forgemap shell-init --install
    EOS
  end

  test do
    assert_equal "forgemap #{version}", shell_output("#{bin}/forgemap --version").strip

    (testpath/"forgemap.config.yaml").write <<~YAML
      root: .
      defaultForge: github
      forges:
        github:
          type: github
          host: github.com
          dir: github
    YAML
    (testpath/"github/kirchDev/forgemap/.git").mkpath
    assert_match "kirchDev/forgemap", shell_output("#{bin}/forgemap list")
  end
end
