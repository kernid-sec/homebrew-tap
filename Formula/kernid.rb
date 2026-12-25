class Kernid < Formula
  desc "Offline-first EU CRA SBOM, ELF/DWARF reachability VEX, and vulnerability CLI"
  homepage "https://kernid.com/cli/"
  version "0.2.5"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.kernid.com/cli/v0.2.5/kernid_0.2.5_darwin_arm64.tar.gz"
      sha256 "9ff5ec8777d55e237cb15a44a31c9d4d4a90b87bb9cff870cf446cc95f7c7d4b"
    else
      url "https://releases.kernid.com/cli/v0.2.5/kernid_0.2.5_darwin_amd64.tar.gz"
      sha256 "95214ca7316ad3191c18af0319ae4d8728f07d1d20737531380dc642e78533d9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.kernid.com/cli/v0.2.5/kernid_0.2.5_linux_arm64.tar.gz"
      sha256 "ba4cbcc42863e23484c52cf0d08441672d4b043338fbb2a40522b7f7e6522559"
    else
      url "https://releases.kernid.com/cli/v0.2.5/kernid_0.2.5_linux_amd64.tar.gz"
      sha256 "a7b4a729469c020ff72ed5d11ad92f7f215eb21cd6ba0154c426f918d1d27c61"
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
