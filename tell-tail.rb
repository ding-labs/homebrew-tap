class TellTail < Formula
  desc "Bounded-memory log throughput and severity monitor"
  homepage "https://tell-tail.dev/"
  version "0.6.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.6.0/tell-tail-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "b9aa5f23ce62340be7bb2d06039d4ce850005770d6f8d2488f5f3b1fce64c65e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.6.0/tell-tail-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9244683ea5fa132b64d745d01f5abe0aa46c4792993fd3cc93c77fc8e546acb2"
    end
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.6.0/tell-tail-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8b662a0b1ef196480b3136bf08bb31d9fa4160ea2b77179c879cb7883bb4d208"
    end
  end

  def install
    bin.install "tell-tail"
    pkgshare.install "THIRD_PARTY_NOTICES.md", "THIRD_PARTY_LICENSES", "BUILD.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tell-tail --version")
    output = pipe_output("#{bin}/tell-tail --output json", "INFO one\nWARN two\nFATAL three\nunknown\n", 0)
    snapshot = JSON.parse(output)
    assert_equal 4, snapshot.dig("totals", "records")
    assert_equal 1, snapshot.dig("totals", "levels", "warn")
    assert_equal 0.25, snapshot["error_ratio"]
  end
end
