class Flightstack < Formula
  desc "CLI and Agent for FlightStack - Self-hosted CI/CD for Flutter"
  homepage "https://flightstack.dev"
  version "1.6.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voostack/flightstack-releases/releases/download/cli-v1.6.10/flightstack-1.6.10-macos-arm64.tar.gz"
      sha256 "df80143177744521dcd04fa58a6acc00f1ac3163f9f7d6ef647ea4bc011db83c"
    end
    on_intel do
      url "https://github.com/voostack/flightstack-releases/releases/download/cli-v1.6.10/flightstack-1.6.10-macos-x64.tar.gz"
      sha256 "eb14c81df922b41e5755c88bedd836ff860ecee93b078cb70145f4da8a8fe4e2"
    end
  end

  def install
    bin.install "flightstack"
    bin.install "flightstack-agent"
  end

  test do
    assert_match "FlightStack CLI", shell_output("#{bin}/flightstack --version")
  end
end
