class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.15.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "b9fbb1ff50c6b403efc02a4fe49439b10c3441ece3f8038d37b4fb1dd091ffad"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.15.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "79c7ce8c2a1888f721f3f4b95746439fe09c0000fc81a86e6c93381717d2a44e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.15.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d73f20ab12bd53eb8539685595ff0bebb382286d2f363e0b3f7f9d5974ae39b"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.15.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ed73e5af7b1aa0d3cdd6805cd6b5273d331379c1cc1f6091367567587e75aeec"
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
