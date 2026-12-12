class Panoptes < Formula
  desc "Real-time multi-agent CLI session monitoring dashboard"
  homepage "https://github.com/benmoriceau/panoptes"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/benmoriceau/panoptes/releases/download/v0.1.0/panoptes-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "d94a32d8fea050a90a5cbfd5b9b547cc5821a488da48587d95452fba3e9fb632"
    else
      url "https://github.com/benmoriceau/panoptes/releases/download/v0.1.0/panoptes-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "fecc2dd4d752419f8e9751f05aa42c1ef0a03c99234aca9680e43579c8336ce5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/benmoriceau/panoptes/releases/download/v0.1.0/panoptes-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "237fb21ab021b9d61b22cdea4a0c2453ecc6eb73b5e0b141d07b84ea338c74b2"
    else
      url "https://github.com/benmoriceau/panoptes/releases/download/v0.1.0/panoptes-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d94238732d2eb3486491722194121eac615865f3423decf8721cad9ccddcece"
    end
  end

  def install
    bin.install "panoptes"
    doc.install "README.md"
    prefix.install "LICENSE", "NOTICE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/panoptes --version")
  end
end
