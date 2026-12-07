class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.16.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "15ad7ba18739e201fb7b013357931c1a00500d12bf16ca55a1b9eb2f9dd23b8d"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.16.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "f1ee2055e05ea0a0b87fead7874480d213ac7627dc68c4614b3cfb04adf669aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.16.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3f1e5054996515199d470eca121bdb5b22022b6e8839453062ae446f218fe2b7"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.16.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7f66fa5e12cd8cfc25ad4647009a4c0f92c7ec01d1d17d510d0542863040896d"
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
