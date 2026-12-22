class PacliteSandbox < Formula
  desc "Test fixture for Paclite's live MCP suite. Not real software."
  homepage "https://github.com/jtippett/paclite-sandbox"
  version "1.0.0"
  license "Unlicense"

  on_macos do
    on_arm do
      url "https://github.com/jtippett/paclite-sandbox/releases/download/v1.0.0/paclite-sandbox-1.0.0-darwin-arm64.tar.gz"
      sha256 "bfb71fc21cc07c89b4365eebabd0f2ca86f12625abbf9d0bfd3c99161baff9f4"
    end

    on_intel do
      url "https://github.com/jtippett/paclite-sandbox/releases/download/v1.0.0/paclite-sandbox-1.0.0-darwin-amd64.tar.gz"
      sha256 "bfb71fc21cc07c89b4365eebabd0f2ca86f12625abbf9d0bfd3c99161baff9f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jtippett/paclite-sandbox/releases/download/v1.0.0/paclite-sandbox-1.0.0-linux-arm64.tar.gz"
      sha256 "bfb71fc21cc07c89b4365eebabd0f2ca86f12625abbf9d0bfd3c99161baff9f4"
    end

    on_intel do
      url "https://github.com/jtippett/paclite-sandbox/releases/download/v1.0.0/paclite-sandbox-1.0.0-linux-amd64.tar.gz"
      sha256 "bfb71fc21cc07c89b4365eebabd0f2ca86f12625abbf9d0bfd3c99161baff9f4"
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
