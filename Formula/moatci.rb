# Written by the release of moatci. Do not edit by hand.
class Moatci < Formula
  desc "Open a terminal inside a GitHub Actions job while it runs on MoatCI"
  homepage "https://github.com/moatci/cli"
  version "0.6.1"
  license :cannot_represent

  on_macos do
    url "https://github.com/moatci/cli/releases/download/v0.6.1/moatci-0.6.1-macos.tar.gz"
    sha256 "9fdf79c7ab432bfbe9c66a6c1dc819b4b6e661cf564f19096b1a37e607d23dc7"
  end

  on_linux do
    on_arm do
      url "https://github.com/moatci/cli/releases/download/v0.6.1/moatci-0.6.1-linux-arm64.tar.gz"
      sha256 "a3f2aee43a8fa1385d60e51d1569a50a41af4e4936326189ad446a2324bb7679"
    end
    on_intel do
      url "https://github.com/moatci/cli/releases/download/v0.6.1/moatci-0.6.1-linux-x86_64.tar.gz"
      sha256 "7cdd49da1d83a6ebfd5cfe5de4acc5c5b14817dc278ad90967358884558f6051"
    end
  end

  def install
    bin.install "moatci"
    prefix.install "LICENSE.md", "THIRD-PARTY-LICENSES.md"
  end

  test do
    assert_equal "moatci #{version}", shell_output("#{bin}/moatci --version").strip
  end
end
