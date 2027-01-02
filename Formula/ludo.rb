class Ludo < Formula
  desc "Hourly cloud agent sandboxes on Hetzner Cloud & OVH Public Cloud"
  homepage "https://github.com/bilalbayram/ludo"
  version "0.3.8"
  license :cannot_represent # MITNC-1.0 (source-available)

  on_macos do
    on_arm do
      # begin:darwin-arm64
      url "https://github.com/bilalbayram/ludo/releases/download/v0.3.8/ludo-0.3.8-darwin-arm64.tar.gz"
      sha256 "dad7b92a10e755cc875e06bbf5c59ae3769be34a1150e237130381058e40201d"
      # end:darwin-arm64
    end
  end

  on_linux do
    on_arm do
      # begin:linux-arm64
      url "https://github.com/bilalbayram/ludo/archive/refs/tags/v0.3.8.tar.gz"
      sha256 "100fc5a1eaeb030cff5f8c2c407dd9a7fca4ee793d028317d13613b3ef9531c4"
      # end:linux-arm64
    end

    on_intel do
      # begin:linux-x86_64
      url "https://github.com/bilalbayram/ludo/releases/download/v0.3.8/ludo-0.3.8-linux-x86_64.tar.gz"
      sha256 "c583f4b7ed53a3a2c46b4299cb67352d5f0030844761ae24abbea358113b73ba"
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
