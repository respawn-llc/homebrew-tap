class Kent < Formula
  desc "Minimal terminal coding agent for professional engineering workflows"
  homepage "https://github.com/respawn-llc/kent"
  url "https://github.com/respawn-llc/kent/releases/download/v2.16.1/kent_2.16.1_darwin_arm64.tar.gz"
  sha256 "17c7084040d8657918ff1f7d65240ef149192280a43a7502cd889fa8ce794ea7"
  license "AGPL-3.0-only"

  bottle do
    root_url "https://ghcr.io/v2/respawn-llc/tap"
    manifest_sha256 "6f40fea194e315194c5b09aa9c13fa839aa1e41a9c0b3fdca6c340e51272abbe"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e47585a5f35acd0c03d923a49f130555ba26aec2b25ec81e011030939c698258"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "9e3fe2733fd6c5684af8e0663c3e66d6fac5041e1f8889efedeb6abfcb95b46e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "66e16d658fdaead50c24e6fb6ffe1718beb62781ab7fee5d5b4126a1b68f4edc"
  end

  depends_on "ripgrep"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/respawn-llc/kent/releases/download/v2.16.1/kent_2.16.1_linux_arm64.tar.gz"
      sha256 "9385e11537be61fbd0113bc5ae8874c4c2e83749bea174b26be193941ca770f5"
    end
    on_intel do
      url "https://github.com/respawn-llc/kent/releases/download/v2.16.1/kent_2.16.1_linux_amd64.tar.gz"
      sha256 "d1c089431a361e7f3a242ea31ef6954a34034896e8bc0c0e0bcb2db6eaffd206"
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
