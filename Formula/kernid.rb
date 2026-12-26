class Kernid < Formula
  desc "Offline-first EU CRA & Machinery (EU) 2023/1230 SBOM, DWARF VEX, and compliance CLI"
  homepage "https://kernid.com/cli/"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.kernid.com/cli/v0.3.0/kernid_0.3.0_darwin_arm64.tar.gz"
      sha256 "d2696c11376c6501641fa5aa9d57192249eda752fc93e28bb60bf87b3332d41f"
    else
      url "https://releases.kernid.com/cli/v0.3.0/kernid_0.3.0_darwin_amd64.tar.gz"
      sha256 "1e1d0358da88b438d2cd7ea12682bb899865641be78d2670898e504283f89264"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.kernid.com/cli/v0.3.0/kernid_0.3.0_linux_arm64.tar.gz"
      sha256 "5cd5f2aaa9f3fa7b1115214a83ec0d954e36dee002dc5916536e3b069ed69279"
    else
      url "https://releases.kernid.com/cli/v0.3.0/kernid_0.3.0_linux_amd64.tar.gz"
      sha256 "373359d34c89943a3276173ba4e313687c020f989118ff68b80d7b0bf77009bc"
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
