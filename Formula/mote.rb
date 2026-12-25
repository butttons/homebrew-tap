class Mote < Formula
  desc "Self-hosted iOS Simulator and Android Emulator fleet for humans and agents"
  homepage "https://github.com/butttons/mote"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.3/mote-darwin-arm64.tar.gz"
      sha256 "31ca15b277d9f6566a42be6d5ccea3d5e9a9bc90c3ba4cddc7308aac72309eef"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.3/mote-darwin-amd64.tar.gz"
      sha256 "0552dce3ee0607981a3efe726a765105d9623aa5bedde2692dc2e10a72a2099f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.3/mote-linux-arm64.tar.gz"
      sha256 "4c2a508ec4ccc6f820fea5e9d2595e3d6315eb976883647f0a0a1382a3417867"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.3/mote-linux-amd64.tar.gz"
      sha256 "9a1d7d8f8b397b8d4949572d61c9eb48fcebe3d85b39ff6ed9597dde682a599b"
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
