# Written by scripts/release.sh for uno 0.1.7; do not edit by hand.
class Uno < Formula
  desc "Uno, the unocode coding agent for the terminal"
  homepage "https://unocode.motiontic.com"
  version "0.1.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.7/uno-aarch64-apple-darwin"
      sha256 "f1077e7128c748745de491974afcfa85320b9f00911bda1f3a1732b40e0ba52d"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.7/uno-x86_64-apple-darwin"
      sha256 "df02c59b29163f5f712ad9d1bc83b77d4906f5545b71c5454723d2be5052e6e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.7/uno-aarch64-unknown-linux-musl"
      sha256 "3b5dd782ddc1ee274656811838e6420e9cc585a018c889ef3d58fbb0d36dc470"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.7/uno-x86_64-unknown-linux-musl"
      sha256 "45800abe773a088b355c20701edaba7538cd9964cba4c9c3fcefa63d73505f29"
    end
  end

  def install
    bin.install Dir["uno-*"].first => "uno"
  end

  test do
    assert_equal "uno #{version}", shell_output("#{bin}/uno --version").strip
  end
end
