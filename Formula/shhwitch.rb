class Shhwitch < Formula
  desc "Rotate T3 Code accounts using provider quota windows"
  homepage "https://github.com/ericlitman/shhwitch"
  version "0.2.3"

  on_macos do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.3/shhwitch_0.2.3_darwin_arm64.tar.gz"
      sha256 "c633de73a0bf109ee9b7a4fef5edee418f22e74b3eeb809ebe77945e4bf4b35e"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.3/shhwitch_0.2.3_darwin_amd64.tar.gz"
      sha256 "0efc10f4b80d561a4c98b2028dd6535e1f29aa7a23d847b382c34e19aa936578"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.3/shhwitch_0.2.3_linux_arm64.tar.gz"
      sha256 "5cf68bd84c3c6b35c9fbcefb998f04df85419fb8b09190218a320cf12b28098e"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.3/shhwitch_0.2.3_linux_amd64.tar.gz"
      sha256 "189f99927603b1c4728fc19fe801196cafcddf970fb40b28cc67eaba0bb79501"
    end
  end

  def install
    bin.install "shhwitch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shhwitch --version")
  end
end
