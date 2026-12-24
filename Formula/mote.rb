class Mote < Formula
  desc "Self-hosted iOS Simulator and Android Emulator fleet for humans and agents"
  homepage "https://github.com/butttons/mote"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.1/mote-darwin-arm64.tar.gz"
      sha256 "ecb377dfbb2e291b8471fb428143e7c8f00d0b36cf830679834a9bc8d68331ae"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.1/mote-darwin-amd64.tar.gz"
      sha256 "ff2dcaa3b7d8ade734b570939f20f616adc56756b35f9de7944900d77b4f887b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.1/mote-linux-arm64.tar.gz"
      sha256 "68f3b9d295462de45c9cf13e636fa7e6c6c646412e3de34a4b3d37f703c739cd"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.1/mote-linux-amd64.tar.gz"
      sha256 "bb1ecd8241da906e115e7a25706b8e7064804bcb1f3dd1e47c2414597e987767"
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
