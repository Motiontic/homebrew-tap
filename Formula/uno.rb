# Written by scripts/release.sh for uno 0.1.8; do not edit by hand.
class Uno < Formula
  desc "Uno, the unocode coding agent for the terminal"
  homepage "https://unocode.motiontic.com"
  version "0.1.8"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.8/uno-aarch64-apple-darwin"
      sha256 "4c305f7f52bfafebe6671ca2b2e0b68d11d81906060265a5d520f371f59e03ef"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.8/uno-x86_64-apple-darwin"
      sha256 "0c1f6008fb25bfad88bd510dace5de7feee947da788bc5553b773901091d4bd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.8/uno-aarch64-unknown-linux-musl"
      sha256 "ace1a4bbf632d55868cdbc33582bd3a2297518af06406a1aa8e87f8003b532a5"
    end
    on_intel do
      url "https://github.com/motiontic/unocode-releases/releases/download/v0.1.8/uno-x86_64-unknown-linux-musl"
      sha256 "10cd0be2cce7bb6280d585476ad4e8de84ad8f4d2f91abf6328bc825857372dc"
    end
  end

  def install
    bin.install Dir["uno-*"].first => "uno"
  end

  test do
    assert_equal "uno #{version}", shell_output("#{bin}/uno --version").strip
  end
end
