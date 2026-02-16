class Volt < Formula
  desc "The API client that respects you — offline-first, git-native, single binary"
  homepage "https://github.com/volt-api/volt"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/volt-api/volt/releases/download/v1.0.0/volt-macos-aarch64"
      sha256 "091458abffd01a8b73b3c80161c8ceee04910739dcd4b13e9d3353911f6e2812"
    end
    on_intel do
      url "https://github.com/volt-api/volt/releases/download/v1.0.0/volt-macos-x86_64"
      sha256 "648a79778e1eedb0817c4b1b651371dbe76fabcb0b9bae8d6fbe16a41d76a47c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/volt-api/volt/releases/download/v1.0.0/volt-linux-aarch64"
      sha256 "465408d57ce6cd2a4a59ca13cd5c2f879ad643ab1a99fc73c626ae0e06291cc8"
    end
    on_intel do
      url "https://github.com/volt-api/volt/releases/download/v1.0.0/volt-linux-x86_64"
      sha256 "d913042ec104212f7677dac40f02bd9e88913fa27fd140204e2e4bd66c4b211c"
    end
  end

  def install
    binary = Dir["volt-*"].first || "volt"
    mv binary, "volt"
    chmod 0755, "volt"
    bin.install "volt"
  end

  test do
    assert_match "volt", shell_output("#{bin}/volt --version 2>&1", 0)
  end
end
