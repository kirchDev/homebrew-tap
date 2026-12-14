class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.26.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "34ea24caec70f5191b5cef5fbe7af0b0cecf56136c95b42f533204ce645ef956"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.26.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "1ad0b074c9edaa8b500a1f968f09ce2c95989d6dcde7860b2b1ea2f13aac5231"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.26.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c7f45150e839d09c5ae891705a652a22cc89e38e0f7223f3df7a010c83b3abe2"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.26.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da566eae014e85084a52d751b5a725bc8dd84acf4ef1b1967d0e91b92e082ebd"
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
