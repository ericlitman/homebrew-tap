class Shhwitch < Formula
  desc "Rotate T3 Code accounts using provider quota windows"
  homepage "https://github.com/ericlitman/shhwitch"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.0/shhwitch_0.2.0_darwin_arm64.tar.gz"
      sha256 "922bbc3cb6655bba2b981f55beb4f13b8beacdab962a784a34e2511626f2f23b"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.0/shhwitch_0.2.0_darwin_amd64.tar.gz"
      sha256 "c4c2ece9133431905bba6027350fc227fd2c90554b15c7ed1fc811ec9898e5cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.0/shhwitch_0.2.0_linux_arm64.tar.gz"
      sha256 "904b99f8de03c136b76875a42077dc0c621d13a33e28dd0a3564f9fab4788fee"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.0/shhwitch_0.2.0_linux_amd64.tar.gz"
      sha256 "432e8ae9550ce0c650eb7056de7c94823c1872e2fbcb8ad0c2c92bd83185ceb8"
    end
  end

  def install
    bin.install "shhwitch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shhwitch --version")
  end
end
