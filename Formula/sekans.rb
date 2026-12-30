class Sekans < Formula
  desc "Click what looks wrong in your running app and send it to a coding agent"
  homepage "https://github.com/bilalbayram/sekans"
  version "0.5.0"
  license :cannot_represent # MITNC-1.0 (source-available)

  on_macos do
    on_arm do
      url "https://github.com/bilalbayram/sekans/releases/download/v0.5.0/sekans-0.5.0-darwin-arm64.tar.gz"
      sha256 "ed0775149364c70692813f976b058a1073f70e5a80e0671fb85472019af13bf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bilalbayram/sekans/releases/download/v0.5.0/sekans-0.5.0-linux-arm64.tar.gz"
      sha256 "d7ab44ef8166c03a78daacc512e46b9f0ed4eed710cd92f0e28d8083a34ba819"
    end

    on_intel do
      url "https://github.com/bilalbayram/sekans/releases/download/v0.5.0/sekans-0.5.0-linux-x86_64.tar.gz"
      sha256 "dd905831af17b3c7698029fe725fdc05ecfb989944572271c937618a633b061b"
    end
  end

  def install
    bin.install "sekans"
  end

  def caveats
    <<~EOS
      For live iOS Simulator streaming on macOS, also install AXe:
        brew install cameroncooke/axe/axe
    EOS
  end

  test do
    assert_match "sekans #{version}", shell_output("#{bin}/sekans --version")
  end
end
