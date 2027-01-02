class T3Relay < Formula
  desc "Control Chrome and Helium tabs from a native CLI, CDP relay and MCP server"
  homepage "https://github.com/bilalbayram/t3-relay"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  on_macos do
    on_arm do
      # begin:darwin-arm64
      url "https://github.com/bilalbayram/t3-relay/releases/download/v0.3.0/t3-relay-v0.3.0-macos-arm64.tar.gz"
      sha256 "d5cfb3b49f402f6858b6592b5d7d9b820c6b6aec0a24dea110ab69726d7ccb6d"
      # end:darwin-arm64
    end
  end

  def install
    bin.install "t3-relay"
  end

  def caveats
    <<~EOS
      Run t3-relay install to unpack the matching extension.
      Load or reload ~/.t3-relay/extension in Chrome or Helium with Developer mode enabled.
    EOS
  end

  test do
    assert_match "t3-relay #{version}", shell_output("#{bin}/t3-relay --version")
    system bin/"t3-relay", "install", "--dir", testpath/"extension"
    assert_equal version.to_s, JSON.parse((testpath/"extension/manifest.json").read)["version"]
  end
end
