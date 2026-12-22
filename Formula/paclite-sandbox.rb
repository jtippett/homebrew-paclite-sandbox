class PacliteSandbox < Formula
  desc "Test fixture for Paclite's live MCP suite. Not real software."
  homepage "https://github.com/jtippett/paclite-sandbox"
  version "1.1.0"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/jtippett/paclite-sandbox/releases/download/v1.1.0/paclite-sandbox-1.1.0-darwin-arm64.tar.gz"
      sha256 "535547a3ca6c94dd9b0024cf562707a7fe9e668dd63cccbc5d7ce56870564ea8"
    end

    on_intel do
      url "https://github.com/jtippett/paclite-sandbox/releases/download/v1.1.0/paclite-sandbox-1.1.0-darwin-amd64.tar.gz"
      sha256 "535547a3ca6c94dd9b0024cf562707a7fe9e668dd63cccbc5d7ce56870564ea8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jtippett/paclite-sandbox/releases/download/v1.1.0/paclite-sandbox-1.1.0-linux-arm64.tar.gz"
      sha256 "535547a3ca6c94dd9b0024cf562707a7fe9e668dd63cccbc5d7ce56870564ea8"
    end

    on_intel do
      url "https://github.com/jtippett/paclite-sandbox/releases/download/v1.1.0/paclite-sandbox-1.1.0-linux-amd64.tar.gz"
      sha256 "535547a3ca6c94dd9b0024cf562707a7fe9e668dd63cccbc5d7ce56870564ea8"
    end
  end

  def install
    binary = buildpath.glob("**/paclite-sandbox").reject(&:directory?).first
    raise "binary `paclite-sandbox` not found in extracted release asset" if binary.nil?
    bin.install binary => "paclite-sandbox"
  end

  test do
    assert_predicate bin/"paclite-sandbox", :exist?
  end
end
