class Mote < Formula
  desc "Self-hosted iOS Simulator and Android Emulator fleet for humans and agents"
  homepage "https://github.com/butttons/mote"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.4/mote-darwin-arm64.tar.gz"
      sha256 "fcc01187ea0ce891f54f70a30be1638f6af134a6f2df4f9412d116e25515a428"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.4/mote-darwin-amd64.tar.gz"
      sha256 "c2a9c33f0b0f2eac0b6b46aa79f4d49615cefa9ef93329feea37ceea55c04ac4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.4/mote-linux-arm64.tar.gz"
      sha256 "1d1b316a2d7838457777c4a32071b7e0035c9a954b0cdde18b3e39c7205e1a0d"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.4/mote-linux-amd64.tar.gz"
      sha256 "5d67883b826a55d5515038bab23518bc628260c2571f4d089541433ea0f3c631"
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
