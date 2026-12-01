class Mirrorproxy < Formula
  desc "Standalone source manager for MirrorProxy"
  homepage "https://github.com/inbjo/MirrorProxy"
  version "1.8.3"
  license "MIT"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.3/mirrorproxy-client-aarch64-apple-darwin.tar.gz"
      sha256 "67f25bf68b4e79a41ba14c2a9c8c49d19ac0b6b7edf3ce57afa5fe8c2399a79e"
    else
      url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.3/mirrorproxy-client-x86_64-apple-darwin.tar.gz"
      sha256 "921a6b0feb8ccf8bff9b435f069d34fdfa8e95f14c217e74d5b273f4e0d06324"
    end
  end
  on_linux do
    url "https://github.com/inbjo/MirrorProxy/releases/download/v1.8.3/mirrorproxy-client-x86_64-unknown-linux-musl.tar.gz"
    sha256 "ae80b1e8bbd3444020ea7ce74dd26ee2eb5be099bf891a29df8022bdbd4701f1"
  end
  def install
    bin.install "mirrorproxy"
  end
  test do
    system "#{bin}/mirrorproxy", "--version"
  end
end
