class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.27.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "df57b07c1d72feed47a079e66ac9dfad0d9b5eb16cb36d2ee7d26b2862bee58e"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.27.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "acfe419444193589d8e3170977d507bdc9b4d9eb25977100005fb528d62962ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.27.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8a91dc06239c37a8c67276c537e3668b688b6aae8af5a21910464d04c7da9ee1"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.27.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "401aca0f7b50e9d68b37eef99fd7b7fbf2ebe15e3943e83648ad73f08d6d8552"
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
