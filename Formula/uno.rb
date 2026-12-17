# Written by scripts/release.sh for uno 0.1.9; do not edit by hand.
class Uno < Formula
  desc "Uno, the unocode coding agent for the terminal"
  homepage "https://unocode.motiontic.com"
  version "0.1.9"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.9/uno-aarch64-apple-darwin"
      sha256 "7ebcf42fd34f08477d854130b725b8bf38f47ae309ae15db3d4c9e9735fe0867"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.9/uno-x86_64-apple-darwin"
      sha256 "c77db74ecc66027bb4e9f6f7e542173f715d0c8f1d8f8fd34a590c160f74d30c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.9/uno-aarch64-unknown-linux-musl"
      sha256 "c744ebd1172ee8f409e15ff22634b8737d5577bdfdecbd324298ca97a0a87b76"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.9/uno-x86_64-unknown-linux-musl"
      sha256 "a40b9df6092c1e996bb245db21c754916b03aedab24ec7a6cbae5c3a0235c016"
    end
  end

  def install
    bin.install Dir["uno-*"].first => "uno"
  end

  test do
    assert_equal "uno #{version}", shell_output("#{bin}/uno --version").strip
  end
end
