class Daana < Formula
  class GlibcRequirement < Requirement
    MINIMUM_VERSION = "2.38".freeze

    fatal true

    satisfy(build_env: false) do
      found = OS::Linux::Glibc.system_version
      !found.null? && found >= Version.new(MINIMUM_VERSION)
    end

    def message
      found = OS::Linux::Glibc.system_version
      detected = found.null? ? "System glibc not detected." : "System glibc #{found} found."
      "#{detected} Daana requires system glibc #{MINIMUM_VERSION} or newer on Linux AMD64."
    end
  end

  desc "Command-line interface for the Daana platform"
  homepage "https://daana.dev"
  url "https://github.com/daana-code/daana/releases/download/v1.0.0-rc.8/daana-cli_1.0.0-rc.8_darwin_arm64.tar.gz"
  sha256 "28adca3691f7fb200b59304dff27c7b3949feb832ee909bc29d5241a258e29d3"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/daana-code/daana/releases/download/v1.0.0-rc.8/daana-cli_1.0.0-rc.8_linux_arm64.tar.gz"
      sha256 "ad8aec191ee045d6a182c5aaa9e9ebb2bdc96bbcd3caf7ccf082b462a1edb9c5"
    end

    on_intel do
      url "https://github.com/daana-code/daana/releases/download/v1.0.0-rc.8/daana-cli_1.0.0-rc.8_linux_amd64.tar.gz"
      sha256 "391b89027d7725e3b9a180b241048564a38871b0e5a634e03a64d395fbe9dfbc"
      depends_on GlibcRequirement
    end
  end

  def install
    bin.install "daana"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/daana --version")
  end
end
