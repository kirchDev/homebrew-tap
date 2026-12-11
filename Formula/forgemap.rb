class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.22.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "652ca48cb14943ff5c9926e9e819caf17bda1e97798f4ff4a5eb794b58b6b770"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.22.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "63597e56ec41bfde2f35bce130a9d169f3fbe1b501390d6dec219ef002ad3d61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.22.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91dee69d5e4b3445961d329c6d1b3585ae2e981fe2535a3ae32893f441a4e21c"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.22.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "18a1471cb7da107c28bd3f06dc2df9b0eab009907780954a9d39071a05b51c78"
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
