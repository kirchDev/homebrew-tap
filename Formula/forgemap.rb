class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.28.1/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "359c8612b7a9acc99124537421f18093137d64474563329b03098e4fb0f2e779"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.28.1/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "601c7c02a09615114a52248b14f594ea86e936699f5475cc8010ceb4fc5cb507"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.28.1/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "840e6bf95e9bf7894e94c30e19fb5f64dcb9040a37a2596e8eab1860b681e93b"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.28.1/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2aea14efa660e389af6179d724684e3459519f7ff6961f9bbdf7a43d50bebfca"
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
