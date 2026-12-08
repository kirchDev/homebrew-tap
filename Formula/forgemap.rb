class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.20.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "e734c245ae7f311a63c34a5bd829afb4a025236a527074fa895377b39f020fd1"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.20.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "862aedba88a98ad21ea315f8123c04a489d91333bb47e6aa405063c09b1a66f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.20.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1736350273c82063351c41b55e8e9e837a63c05ab601da52ac739df87e6bef93"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.20.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8a6ce384e40280e47dbff3b18213144632b4399f3ef840c8ddd7215b1a73a52d"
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
