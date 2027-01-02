class Ludo < Formula
  desc "Hourly cloud agent sandboxes on Hetzner Cloud & OVH Public Cloud"
  homepage "https://github.com/bilalbayram/ludo"
  version "0.2.0"
  license :cannot_represent # MITNC-1.0 (source-available)

  on_macos do
    on_arm do
      # begin:darwin-arm64
      url "https://github.com/bilalbayram/ludo/releases/download/v0.2.0/ludo-0.2.0-darwin-arm64.tar.gz"
      sha256 "27ad218989c830e2339ac02f5fb57fca49de48022171e8a431f4f161beffa184"
      # end:darwin-arm64
    end
  end

  on_linux do
    on_arm do
      # begin:linux-arm64
      url "https://github.com/bilalbayram/ludo/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "32b688f682ed540fbfdbc737de539b365aa45bc020906da7a5feba4879765eb4"
      # end:linux-arm64
    end

    on_intel do
      # begin:linux-x86_64
      url "https://github.com/bilalbayram/ludo/releases/download/v0.1.0/ludo-0.1.0-linux-x86_64.tar.gz"
      sha256 "5fc26d29636e19e699e1e1ef1d6d08dcf0bf4878d1a5db0069e8d3ce61485691"
      # end:linux-x86_64
    end
  end

  def install
    if File.exist?("ludo")
      bin.install "ludo"
    else
      blood = which("blood")
      unless blood&.executable?
        odie <<~EOS
          No prebuilt ludo binary is published for this platform yet, and Blood (`blood`) was not found on PATH.
          Publish the platform tarball via `./scripts/release-local.sh --publish`,
          or install from source: https://github.com/bilalbayram/ludo
        EOS
      end
      ENV["BLOOD_CPU"] = "generic"
      system blood, "build", "--release", "-o", "ludo"
      bin.install "ludo"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ludo --version")
  end
end
