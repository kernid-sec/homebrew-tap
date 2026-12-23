class Kernid < Formula
  desc "Offline-first EU CRA SBOM, ELF/DWARF reachability VEX, and vulnerability CLI"
  homepage "https://kernid.com/cli/"
  version "0.2.4"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.kernid.com/cli/v0.2.4/kernid_0.2.4_darwin_arm64.tar.gz"
      sha256 "5f73c3fe081104223c00a68ca0644719fe0c6b8415decc5480944f252dcb3af4"
    else
      url "https://releases.kernid.com/cli/v0.2.4/kernid_0.2.4_darwin_amd64.tar.gz"
      sha256 "c61fc974ca8025b4a40ecfa0a0d8315b6f0cac5f7c6e20b077bf2c1d7824c0b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.kernid.com/cli/v0.2.4/kernid_0.2.4_linux_arm64.tar.gz"
      sha256 "5eb816986b1979ff3d70796df825b925a4c9e80b23a8c3f84228cf004fc45367"
    else
      url "https://releases.kernid.com/cli/v0.2.4/kernid_0.2.4_linux_amd64.tar.gz"
      sha256 "38ac2e4b649d43c5d2540407d625195fe8bf2af327182218b57d2ec8ef59a143"
    end
  end

  def install
    bin.install "kernid"
  end

  def caveats
    <<~EOS
      Verify your local installation and embedded EU/CISA KEV index:
        kernid version
        kernid db info --offline

      Documentation and license terms:
        https://kernid.com/cli/
        https://kernid.com/en/terms/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kernid version")
  end
end
