class Mirrorproxy < Formula
  desc "Standalone source manager for MirrorProxy"
  homepage "https://github.com/inbjo/MirrorProxy"
  version "1.8.2"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.2/mirrorproxy-client-aarch64-apple-darwin.tar.gz"
      sha256 "bf83d07a40955155020a5d7323a55b3a583f1bd302d0d125c8eff2abf3b36106"
    else
      url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.2/mirrorproxy-client-x86_64-apple-darwin.tar.gz"
      sha256 "588e9c8a3725fbdf037ff53e645e6c5bb058aaabf9dbca972762255bbc1747c0"
    end
  end
  on_linux do
    url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.2/mirrorproxy-client-x86_64-unknown-linux-musl.tar.gz"
    sha256 "fed48d3f09a51ece5da72e2beecda558a802712d346d65a85bb84f2caae56bf6"
  end
  def install
    bin.install "mirrorproxy"
  end
  test do
    system "#{bin}/mirrorproxy", "--version"
  end
end
