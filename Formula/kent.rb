class Kent < Formula
  desc "Minimal terminal coding agent for professional engineering workflows"
  homepage "https://github.com/respawn-llc/kent"
  url "https://github.com/respawn-llc/kent/releases/download/v2.16.0/kent_2.16.0_darwin_arm64.tar.gz"
  sha256 "56feddcc8ac581cca60eca17eb554bf1bc9f02ef18f74898a496a0cafc027660"
  license "AGPL-3.0-only"

  bottle do
    root_url "https://ghcr.io/v2/respawn-llc/tap"
    manifest_sha256 "39411a9a34fdc273069bad127e7905b337e44da9cbe1577adfeafd11e3fc979f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1af4ac487e060b8e19a4da55d846054fc406300f94a4cbe557312a2b6b23fd6f"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "929e9a3995994a77acf4c73bee82fed79966500c9dc18886bfd80928c28f36ca"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2e1d08d944cb89775ccd7f77581b73e77798c2bba45692cbce5f2b7c3c47b779"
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
