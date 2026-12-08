class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.19.1/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "503e4b686c570a6d6565ae3868e891469755235860e54e565525f3c7cb3d1b5a"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.19.1/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "227d095b37599025e0de3d0671c630ac9f5aaf44e1bcbfde2084aaec2cbdc2f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.19.1/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab6f6d944e6c162b10dcb97a06a51fef123402b2e9fc35fe05b524f6173db8e7"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.19.1/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25a80aeccbef7bc3d613fa41e1e98f22c03777589f7cfd12f73dcb921e14b344"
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
