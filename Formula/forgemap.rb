class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.25.0/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "b983ebdd1870c40d089c59aea5e12da5c74fe1e2507a9a8ba87dee5a010355c4"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.25.0/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "8e6ed04452fabf30084ae773e9c769f0927d3332826dd401a4e8f6173eb3aeda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.25.0/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "50f4d79a63ae9aaf86efd76bf2b8cc37775a8ad58ef006bee905275e98d2f21e"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.25.0/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "61bf67fe7dad395d73e19d4bc3b34ff15fbaf3722f408cb4d873e3265374bcb3"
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
