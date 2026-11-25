class Mirrorproxy < Formula
  desc "Standalone source manager for MirrorProxy"
  homepage "https://github.com/inbjo/MirrorProxy"
  version "1.8.1"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.1/mirrorproxy-client-aarch64-apple-darwin.tar.gz"
      sha256 "b6aba40a932f32c4a4e3ee9aa03b40fa735103580c1c4f7ace947c454ae750f2"
    else
      url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.1/mirrorproxy-client-x86_64-apple-darwin.tar.gz"
      sha256 "4587a9df6efc75125a9fba0096732efe665e32c52f7b222c82d6853f5d591668"
    end
  end
  on_linux do
    url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.1/mirrorproxy-client-x86_64-unknown-linux-musl.tar.gz"
    sha256 "e72d8355d779e5dcef222a3e98e2732a0c9f7b72c7f081b2fbf5c9a90aaf0edc"
  end
  def install
    bin.install "mirrorproxy"
  end
  test do
    system "#{bin}/mirrorproxy", "--version"
  end
end
