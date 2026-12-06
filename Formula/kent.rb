class Kent < Formula
  desc "Minimal terminal coding agent for professional engineering workflows"
  homepage "https://github.com/respawn-llc/kent"
  url "https://github.com/respawn-llc/kent/releases/download/v2.15.0/kent_2.15.0_darwin_arm64.tar.gz"
  sha256 "34d83ee44b948dc5207c77bcaf1265830e7f000ed3fcd2d15d38731c5e6d209a"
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
      url "https://github.com/respawn-llc/kent/releases/download/v2.15.0/kent_2.15.0_linux_arm64.tar.gz"
      sha256 "5b0c92167e086f7a06e62a416ba694561781d46fcea43a305928bc4894087600"
    end
    on_intel do
      url "https://github.com/respawn-llc/kent/releases/download/v2.15.0/kent_2.15.0_linux_amd64.tar.gz"
      sha256 "363ee6db25b9e8135aa362c8b56fff6b769fddc8e44d8753650b6ad3a35336d9"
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
