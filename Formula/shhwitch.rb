class Shhwitch < Formula
  desc "Rotate T3 Code accounts using provider quota windows"
  homepage "https://github.com/ericlitman/shhwitch"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.1.0/shhwitch_0.1.0_darwin_arm64.tar.gz"
      sha256 "965f1cbf0cefd824483f8e2e97df756b460c5beae4aae5ebf6538875f52cc9ec"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.1.0/shhwitch_0.1.0_darwin_amd64.tar.gz"
      sha256 "a59d7dfbd263fe8aaf99489ae805d349068165873918e5d09911a57060235ac0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.1.0/shhwitch_0.1.0_linux_arm64.tar.gz"
      sha256 "18e180aba725110ce6a17f11e0781f45a67122c3f033f5bc9109c246130f963b"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.1.0/shhwitch_0.1.0_linux_amd64.tar.gz"
      sha256 "0e11987aeff05e8f4e5fd696ec3101f9b7ec2991fdf632f94e76fca02281ac29"
    end
  end

  def install
    bin.install "shhwitch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shhwitch --version")
  end
end
