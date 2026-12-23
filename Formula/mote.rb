class Mote < Formula
  desc "Self-hosted iOS Simulator and Android Emulator fleet for humans and agents"
  homepage "https://github.com/butttons/mote"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-darwin-arm64.tar.gz"
      sha256 "8ef858ccb8467ef0f908740891714d06b717395d4da105b012fe775215dd5f70"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-darwin-amd64.tar.gz"
      sha256 "33cdeccb13baf1ea2136865868a5b17370b162d34903a8040c1440b4905efc53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-linux-arm64.tar.gz"
      sha256 "2a79c67a6140c36a8a2b5d6d1301773326a325cc757a5f3c3d36acfcc2c90ab9"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-linux-amd64.tar.gz"
      sha256 "008c0493511304c47ca6240d6037ce70edb54d126d8b0d4a03aebebf535f002b"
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
