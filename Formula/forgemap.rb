class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.23.1/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "5f13c8f9244c8af5124f308ef7b0f02da0050a3a3ddf2714ce00df099f414738"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.23.1/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "63b79061b6dcf72c119d5ef86aa24ca44ef195b77bbb8a0f671027113cca92df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.23.1/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2124940ec4be190ea1ccae725573ea1287198f61f84f65db3fa295719676b880"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.23.1/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9244558a922bca028f1ac315f3cf7db088a310eecd6aa135b44e0cf4632bcb03"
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
