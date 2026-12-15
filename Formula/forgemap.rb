class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.26.1/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "2458b49e4f71f49637526bf5367ac86b050840b3de4eeaa67ca275c2138e5ab6"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.26.1/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "706e93dc9a6dd6db4bc624437f28048e888c4b9b002037c19f95e3914f646d19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.26.1/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8df52e1abbe328c05ec1bf4d2f1a4b442886be03e5253e052da6b53302ccb570"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.26.1/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6a25d25c711a40faf2192ea04b77243c581842559d144784a9215d6419109a06"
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
