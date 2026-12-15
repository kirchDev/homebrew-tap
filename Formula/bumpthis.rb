class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.7.1/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.7.1"
      sha256 "64ca6bbd8f74e070fb4c18142dcfe88a60a49d50f2065cb41739644692b3494b"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.7.1/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.7.1"
      sha256 "2bccf45e15040b0768368fddd70d045c9bce1ee4ea980dcef1d5e4416208b136"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.7.1/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.7.1"
      sha256 "4036d0953e4cc5278f69746dede2515210615db72b2b76f09c8204f93050dcc9"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.7.1/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.7.1"
      sha256 "03e798432c7e649e2afad5db8535dddc2b732f0416a2004811859022b3aec2be"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
