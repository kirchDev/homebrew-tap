class Bumpthis < Formula
  desc "Predict the next release version from Conventional Commits"
  homepage "https://github.com/kirchDev/bumpthis"
  license "MIT"

  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.15.0/bumpthis-aarch64-apple-darwin.tar.gz", tag: "v0.15.0"
      sha256 "b1582194e3f4ef6446e99dce08c40756ae5e8fa6329103b41f7f40a341cdb6a5"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.15.0/bumpthis-x86_64-apple-darwin.tar.gz", tag: "v0.15.0"
      sha256 "d8ffe60e9c9fb1eab6037db5f2af3e3a1d35389870b49154a229bf58fb4dae93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.15.0/bumpthis-aarch64-unknown-linux-musl.tar.gz", tag: "v0.15.0"
      sha256 "3071f6060a13b194db7b9b8f8a7481d77a2e2ac10401e01d4d1e1011b8dcad77"
    end
    on_intel do
      url "https://github.com/kirchDev/bumpthis/releases/download/bumpthis-v0.15.0/bumpthis-x86_64-unknown-linux-musl.tar.gz", tag: "v0.15.0"
      sha256 "e23fee4d90a68336ae300285fc252191d4e8201a0aba244fe93036f6136701d1"
    end
  end

  def install
    bin.install "bumpthis"
  end

  test do
    assert_equal "bumpthis #{version}", shell_output("#{bin}/bumpthis --version").strip
  end
end
