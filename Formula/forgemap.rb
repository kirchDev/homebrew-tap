class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.24.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "fd8f416599119df6da4607ca8e0ceb661921a80aad33413a10a0cea71424e856"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.24.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "42ebc5a62c9585d1a71fc692e9031b65e8427583a1bfb393c088f50aa477c0f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.24.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8862f4a7539e05e8938f76ace063c1fe078d3fc0174caa15c4b60e1104efeeb7"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.24.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3851c41aac65a083ff6ea504ecadfa3a9028f87503c3315ccce83372d38417e6"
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
