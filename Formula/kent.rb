class Kent < Formula
  desc "Minimal terminal coding agent for professional engineering workflows"
  homepage "https://github.com/respawn-llc/kent"
  url "https://github.com/respawn-llc/kent/releases/download/v2.16.0/kent_2.16.0_darwin_arm64.tar.gz"
  sha256 "56feddcc8ac581cca60eca17eb554bf1bc9f02ef18f74898a496a0cafc027660"
  license "AGPL-3.0-only"

  bottle do
    root_url "https://ghcr.io/v2/respawn-llc/tap"
  end

  depends_on "ripgrep"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/respawn-llc/kent/releases/download/v2.16.0/kent_2.16.0_linux_arm64.tar.gz"
      sha256 "37c7f2fdc18616dbae338c72ecae68be1e1760239407e42f1574de55c76f743a"
    end
    on_intel do
      url "https://github.com/respawn-llc/kent/releases/download/v2.16.0/kent_2.16.0_linux_amd64.tar.gz"
      sha256 "88369f67c1cfb83655ed3a8f9eabcd67d1808c92bd8d2798d30e003fe9340267"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "kent_#{version}_#{os}_#{arch}" => "kent"
  end

  post_install_steps do
    run "kent",
        args:         ["service", "restart", "--if-installed"],
        base:         :bin,
        must_succeed: false,
        print_stdout: true
  end

  def caveats
    <<~EOS
      Homebrew does not install the Kent server background service.

      If you want one shared background server for all Kent frontends (~70 MB RAM), run:
        kent service install
    EOS
  end

  test do
    assert_match "Usage of kent:", shell_output("#{bin}/kent --help 2>&1")
  end
end
