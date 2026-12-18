class Flightstack < Formula
  desc "CLI and Agent for FlightStack - Self-hosted CI/CD for Flutter"
  homepage "https://flightstack.dev"
  version "1.6.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voostack/flightstack-releases/releases/download/cli-v1.6.9/flightstack-1.6.9-macos-arm64.tar.gz"
      sha256 "dc42644fd9af7b772e267be27073258436e6306bd705ee2d94669f2bbf1faf39"
    end
    on_intel do
      url "https://github.com/voostack/flightstack-releases/releases/download/cli-v1.6.9/flightstack-1.6.9-macos-x64.tar.gz"
      sha256 "f7440873ae4b10cc2fcf35e1bb76e0b054f16521baae5f724aca780eed74115c"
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
