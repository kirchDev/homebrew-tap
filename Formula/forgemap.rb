class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.17.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "c860cf201d35b474025bb6d4b5ed7bc21b39a48f56f22add4fc75e71515908ac"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.17.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "c0d1347cb680b277462f219e04c239690b1efddedd23d547cbb79f2dd400944d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.17.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e98276baada0f6c813570b70822482a4a3c5bc02832bd5d23d6c57998bc7b4d"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.17.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "488bc4e3c25fa87b1e660416d149abb049b7dfa439c9f913b0c739575d6cf7f1"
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
