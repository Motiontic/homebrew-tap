# Written by scripts/release.sh for uno 0.1.5; do not edit by hand.
class Uno < Formula
  desc "Uno, the unocode coding agent for the terminal"
  homepage "https://unocode.motiontic.com"
  version "0.1.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.5/uno-aarch64-apple-darwin"
      sha256 "d77694c2d16688000dc3f369414ce31ca6cdc136faf4b0c15535c487bf921fbf"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.5/uno-x86_64-apple-darwin"
      sha256 "4852f2c2885c384d6be0387796cf2a2a19bf09203847d07c3cff04c400016535"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.5/uno-aarch64-unknown-linux-musl"
      sha256 "334a57650eafd542882697ac5d1d4aca2b1f0a68213cea1d9bf5bf1a3dc67dc1"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.5/uno-x86_64-unknown-linux-musl"
      sha256 "eb74e1acbb0af8c2f98b45affaa3566b7e9a42b8e57238e06d33d1086bfe02c6"
    end
  end

  def install
    bin.install Dir["uno-*"].first => "uno"
  end

  test do
    assert_equal "uno #{version}", shell_output("#{bin}/uno --version").strip
  end
end
