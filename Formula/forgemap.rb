class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.29.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "5e9f9cc4b73d7d44cfbf186a63192aa656bea2855f2a70b141509111afbd0e06"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.29.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "889968d7e431afdad1a1e7a3282f136380e75727bf495208dbdf52cfa5293872"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.29.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0b60400619cc3aad83e24a537ee45f292556bece892d4a4c36711e7daa22aa04"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.29.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b27f4a1f940b48b298b8c3be07492a37988851b836cc4f54aa54d5301371571"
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
