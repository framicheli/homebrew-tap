class Av1converter < Formula
  desc "Batch-convert video files to AV1 using FFmpeg"
  homepage "https://github.com/framicheli/av1converter"
  version "4.0.0"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/framicheli/av1converter/releases/download/v4.0.0/av1converter-aarch64-apple-darwin.tar.gz"
      sha256 "3416f6cea905ffa5192a8209dc028fcab80ff4cd78cc2eada3e8a9de96fe86e5"
    end

    on_intel do
      url "https://github.com/framicheli/av1converter/releases/download/v4.0.0/av1converter-x86_64-apple-darwin.tar.gz"
      sha256 "0ec4370af9c6b3ecc521ae611d3fa6b490f083dda7836b8afbb92b0e23d36011"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/framicheli/av1converter/releases/download/v4.0.0/av1converter-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6faf1ace099a615262d1a14a5c9462075a4888197be2b2386b6a8bfc00c43559"
    end
  end

  def install
    bin.install Dir["av1converter-*"].first => "av1converter"
  end

  test do
    assert_match "av1converter #{version}", shell_output("#{bin}/av1converter --version")
  end
end
