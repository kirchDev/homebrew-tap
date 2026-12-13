class Forgemap < Formula
  desc "Manage local repositories grouped by forge and namespace"
  homepage "https://github.com/kirchDev/forgemap"
  license "MIT"

  # The forgemap release rewrites each url and the sha256 on the line below it.
  on_macos do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.24.1/forgemap-aarch64-apple-darwin.tar.gz"
      sha256 "b49fcff8fae18e13d6b07829ee2d8a860d4b198aab35aeea8d795c784a8176c4"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.24.1/forgemap-x86_64-apple-darwin.tar.gz"
      sha256 "9d897006027c1c976aaafee9e3855655900157838f8c1f6002d3018208f244a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.24.1/forgemap-aarch64-unknown-linux-musl.tar.gz"
      sha256 "75e827534cf525cc3d59486c2530c0599f712289a66686da503c18b61e5157b9"
    end
    on_intel do
      url "https://github.com/kirchDev/forgemap/releases/download/v0.24.1/forgemap-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0542aa95108cea453f477573300f682848a61defa342b05e78d3ce1c05ba8af9"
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
