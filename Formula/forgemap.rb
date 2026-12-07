class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.18.1/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "47b327ab19539816a802ae687fa3f2d3d16a15abb348a53784e1fc5d9f45f7ce"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.18.1/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "1eeec48039d1ebe94b2ea813d927db357e1d668d3a97715c9d7aa747ab4551ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.18.1/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a464bfcdcd0dea776f689768d94d27985b1cd97ce6302e3eaa32a1c18fae63fd"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.18.1/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92bdac69cd4d15527135bc5c249c83fa340991764ba8a96ffe4d7bc695caec5b"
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
