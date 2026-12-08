class TellTail < Formula
  desc "Local monitor for AI tool calls, app logs and MCP servers"
  homepage "https://tell-tail.dev/"
  version "0.7.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.7.0/tell-tail-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "0b5033084878ed1fd2cb7f1eab8f96cfeb6ffeb6f663aae16d8361b438cec598"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.7.0/tell-tail-0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa635665702cb779baaf1d9c9307778c0000b1a4aa2954fc1a26ea4d80d79a23"
    end
    on_arm do
      url "https://github.com/zuchka/tell-tail/releases/download/v0.7.0/tell-tail-0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de74e778d921d1eed051919a8ba45543c62d80d366948c6b1f8fc2b82a0d2428"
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
