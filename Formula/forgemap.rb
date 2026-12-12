class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.23.2/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "711be3b649380f1595319e65622ee40aaf93bb2dadf324374682359b36fc0b72"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.23.2/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "556a7fd67df75f5a555fc976600bfdd596d932f53a0871139392f7efb5b01fea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.23.2/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "018298c0e1429f596770d75866099b027e8a296ba5fa30ba77e4d141f4a5572f"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.23.2/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8552119e4d09c565d4df445d3870b486a7918c9179439bf9d107ab6e46601ec3"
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
