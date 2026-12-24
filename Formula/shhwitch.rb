class Shhwitch < Formula
  desc "Rotate T3 Code accounts using provider quota windows"
  homepage "https://github.com/ericlitman/shhwitch"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.2/shhwitch_0.2.2_darwin_arm64.tar.gz"
      sha256 "9d32b86ed1bef3f535d76ad4524595c673b3033a3d22364366fc48892352fda6"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.2/shhwitch_0.2.2_darwin_amd64.tar.gz"
      sha256 "afd28e4421455e10f790ced08cdba4df73f69fc2adefc8c901b76efbb9a58fd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.2/shhwitch_0.2.2_linux_arm64.tar.gz"
      sha256 "a0c524a9d04bbe66fd241eae3691060a271c50c7ddcb461c021c250b600fdec1"
    end
    on_intel do
      url "https://github.com/ericlitman/shhwitch/releases/download/v0.2.2/shhwitch_0.2.2_linux_amd64.tar.gz"
      sha256 "cd12fff583dbd76c312325039acb5b65b1679e73544dd0ff9cf011e59cf9b713"
    end
  end

  def install
    bin.install "shhwitch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shhwitch --version")
  end
end
