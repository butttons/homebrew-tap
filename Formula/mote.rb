class Mote < Formula
  desc "Self-hosted iOS Simulator and Android Emulator fleet for humans and agents"
  homepage "https://github.com/butttons/mote"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-darwin-arm64.tar.gz"
      sha256 "7d2b6123292fe112e109cb6bb261213be7854422f3014d8e7b364ffaed84e047"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-darwin-amd64.tar.gz"
      sha256 "afc24be23e5e19d19cb21d9df153ce9c4b2790c7d452e4fe0156a928532a3edb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-linux-arm64.tar.gz"
      sha256 "0b03659de3ef407802ad999549f3df61f4f15dcf214af101f4caaf96ffd3aa05"
    end
    on_intel do
      url "https://github.com/butttons/mote/releases/download/v0.1.0/mote-linux-amd64.tar.gz"
      sha256 "224d0ce329aba56c2953ec7f15251986c8512cb16cc4ecceae63aebb6fff1335"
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
