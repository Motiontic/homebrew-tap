# Written by scripts/release.sh for uno 0.1.6; do not edit by hand.
class Uno < Formula
  desc "Uno, the unocode coding agent for the terminal"
  homepage "https://unocode.motiontic.com"
  version "0.1.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.6/uno-aarch64-apple-darwin"
      sha256 "593830c153b673f6f0439414099085fe1106d4e6d115d99351d0172a7cccc4aa"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.6/uno-x86_64-apple-darwin"
      sha256 "dfc8d8bde0cb2fdbd899f0657ba36fa73a15666efb1c4fabc5cb6cfaca349ce1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.6/uno-aarch64-unknown-linux-musl"
      sha256 "3ff62b7bbc66b952af3b0d9f7e6f3426aa011e588f64c4d68a3175f6af8cd398"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.6/uno-x86_64-unknown-linux-musl"
      sha256 "e59562a57fbe462922d35388aa9e66249653eaadbbc5cbe47e92719b56458b5e"
    end
  end

  def install
    bin.install Dir["uno-*"].first => "uno"
  end

  test do
    assert_equal "uno #{version}", shell_output("#{bin}/uno --version").strip
  end
end
