class Shhwitch < Formula
  desc "Rotate T3 Code accounts using provider quota windows"
  homepage "https://github.com/ericlitman/shhwitch"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.1/shhwitch_0.2.1_darwin_arm64.tar.gz"
      sha256 "d4135f5b71ed47088e97f7e897b02c25cb0be989f463b70f709e793aa906ee5b"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.1/shhwitch_0.2.1_darwin_amd64.tar.gz"
      sha256 "8fa774df56fb317f25f939b3360a2222aa57f45a135bf0e79453d9b9d45f377c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.1/shhwitch_0.2.1_linux_arm64.tar.gz"
      sha256 "d7231393fc8b0e413ec5f20542a676dcc6fb4360d9d6c43a1e7c10a02b9ace45"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.1/shhwitch_0.2.1_linux_amd64.tar.gz"
      sha256 "8ac768e078bb452cbc6381da5d12f4e99f90c1a8b211aa161796e0238b836be4"
    end
  end

  def install
    bin.install "shhwitch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shhwitch --version")
  end
end
