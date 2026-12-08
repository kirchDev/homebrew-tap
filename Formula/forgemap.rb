class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.19.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "afae570a454361e250ca07d073ab1d0e921bdd1e2dd4b4d14b5700147c0e362d"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.19.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "1a3004f1743301a6fdd1207182bd54a6259c96b37b5104f22f5fa8ce7e3d0c76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.19.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b07cfcdf7a29e24e57fc7c653e93a44fc06515506347d14042196a2a81481cb7"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.19.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7f36303eecdfedc243aef19c39644730af1c0fc1b97036a8968b52b3849513fb"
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
