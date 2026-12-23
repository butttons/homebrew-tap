class Mote < Formula
  desc "Self-hosted iOS Simulator and Android Emulator fleet for humans and agents"
  homepage "https://github.com/butttons/mote"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-darwin-arm64.tar.gz"
      sha256 "cea257766972c50da4d0affc012168b6d549b2bb11616e941f978a91fe5a32a1"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-darwin-amd64.tar.gz"
      sha256 "15f624fe3a1416683c5ac3e5308d93cfc52517fd71f9e51d2b772f6e93e77058"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-linux-arm64.tar.gz"
      sha256 "f56eec901c95e82d7ac0222ace18b02e2f5184b297c22fe9a56d701c7b1d8c14"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-linux-amd64.tar.gz"
      sha256 "8911872b49792356cc95924278a0297a30529f1875310dbea300e8a264ebc2d0"
    end
  end

  def install
    bin.install "mote"
  end

  service do
    run [opt_bin/"mote", "daemon"]
    keep_alive true
    log_path var/"log/mote.log"
    error_log_path var/"log/mote.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mote --version")
  end
end
