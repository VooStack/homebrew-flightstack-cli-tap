class Flightstack < Formula
  desc "CLI and Agent for FlightStack - Self-hosted CI/CD for Flutter"
  homepage "https://flightstack.dev"
  version "1.6.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voostack/flightstack-releases/releases/download/cli-v1.6.9/flightstack-1.6.9-macos-arm64.tar.gz"
      sha256 "5f8eed6203de188481a3535b312b5f2312b0cb2b3ab3a0438ce051805a3fe608"
    end
    on_intel do
      url "https://github.com/voostack/flightstack-releases/releases/download/cli-v1.6.9/flightstack-1.6.9-macos-x64.tar.gz"
      sha256 "2e4c9dad1aa75f57b766060cb728ae22445f51ae8631746010f5f4c15ae00597"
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
