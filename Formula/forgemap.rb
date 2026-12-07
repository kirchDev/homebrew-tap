class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.18.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "a6f2cea6b23ec476fd14e57a66b7a9541f1c89824ef0a04ea19ef93c9542e6f4"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.18.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "ca87f38d2e8cc63450795cf527c1c2281b576da9965064dd8bc4615e5ba04bbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.18.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6999f0f969b321598ac363c0ecbdaaa7f17550c13cbc1ced3a5d57be2586c019"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.18.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "594e1ad79f5ed5463ed1ed02952e9e8467b587c081925f8d148637c443e0aec4"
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
