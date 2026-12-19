class Shhwitch < Formula
  desc "Rotate T3 Code accounts using provider quota windows"
  homepage "https://github.com/ericlitman/shhwitch"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.1.1/shhwitch_0.1.1_darwin_arm64.tar.gz"
      sha256 "fff267928198c8e50db0d27b074a40dbbfbd92217112c4a7847fc44c13e61a62"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.1.1/shhwitch_0.1.1_darwin_amd64.tar.gz"
      sha256 "14c6a96254abc5a160524aa183698b7c1af927696526dd63c2a191a2b7a37049"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.1.1/shhwitch_0.1.1_linux_arm64.tar.gz"
      sha256 "d366389cc6ca530706526101a4d586a1eba10ede60a0586ba2b1f5fff91de06a"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.1.1/shhwitch_0.1.1_linux_amd64.tar.gz"
      sha256 "e76880500fc9e97ae939ef62dbc7ce5f0e881c6d169e334ae0a6bcfbfc5924b3"
    end
  end

  def install
    bin.install "shhwitch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shhwitch --version")
  end
end
