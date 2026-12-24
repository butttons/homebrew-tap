class Mote < Formula
  desc "Self-hosted iOS Simulator and Android Emulator fleet for humans and agents"
  homepage "https://github.com/butttons/mote"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.2/mote-darwin-arm64.tar.gz"
      sha256 "bde5a88595d02cf9b5c04acc29f5c11431ae9529d280634d7bec941061879b68"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.2/mote-darwin-amd64.tar.gz"
      sha256 "66e8b52df8e949ec0f231a9e30ecc203791a8cf1115e15e882d9fec887cd6a17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.2/mote-linux-arm64.tar.gz"
      sha256 "f12f85a0ccdb03bb76ae2d34d8c009a0a642856f4a6480641bbe1b6e6263eef1"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.2/mote-linux-amd64.tar.gz"
      sha256 "3254ad3159f367078aef0689c97ba438b378460b81589f38d2fa8585f1ee7ccf"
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
