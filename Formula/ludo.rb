class Ludo < Formula
  desc "Hourly cloud agent sandboxes on Hetzner Cloud & OVH Public Cloud"
  homepage "https://github.com/bilalbayram/ludo"
  version "0.3.2"
  license :cannot_represent # MITNC-1.0 (source-available)

  on_macos do
    on_arm do
      # begin:darwin-arm64
      url "https://github.com/bilalbayram/ludo/releases/download/v0.3.2/ludo-0.3.2-darwin-arm64.tar.gz"
      sha256 "379adcffbd5b01e881c465a30c14b2bd04bf6f826b5c4f8c742ba75aa86c278f"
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
      url "https://github.com/bilalbayram/ludo/releases/download/v0.3.2/ludo-0.3.2-linux-x86_64.tar.gz"
      sha256 "7d37cde773e114afab95c331cbbc267243fefa900ae09a05f7c0d52c08bf0ed9"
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
