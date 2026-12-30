class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.28.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "a583bffefb04a8920f2e51a203859434f32981580cb90034528f50225567a658"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.28.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "80fabd7333012cc7795f1c230d073a8b70046671a0bad29c2df5ec922ddda879"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.28.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c677ecc4f364dc0368bf0751c73b79503fe48d7477c01ece7d520a514ca663fb"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.28.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c7dcdc86f7126d272a815fc31c01e910693f9453dde698c24266938428d67334"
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
