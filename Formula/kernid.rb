class Kernid < Formula
  desc "Offline-first EU CRA SBOM, ELF/DWARF reachability VEX, and vulnerability CLI"
  homepage "https://kernid.com/cli/"
  version "0.2.6"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.kernid.com/cli/v0.2.6/kernid_0.2.6_darwin_arm64.tar.gz"
      sha256 "a2c99155133433fda33feae5c650a9aacf15f7bb1a63530023f878f4d641a092"
    else
      url "https://releases.kernid.com/cli/v0.2.6/kernid_0.2.6_darwin_amd64.tar.gz"
      sha256 "d262cf825e61153aeee86107eee29b4454730ad70bde2a1271083da3711450e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.kernid.com/cli/v0.2.6/kernid_0.2.6_linux_arm64.tar.gz"
      sha256 "a34c10c56c7f4deae9ea012952463c4f6746f7de0fb9db15f07f0e26d64ea555"
    else
      url "https://releases.kernid.com/cli/v0.2.6/kernid_0.2.6_linux_amd64.tar.gz"
      sha256 "a3d77a8023b9eab35584c2899f89a90ddca81002d3bbb307eded0cbbcbb4aebf"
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
