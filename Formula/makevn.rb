class Makevn < Formula
  desc "Terminal-first workflows for Java Maven repositories"
  homepage "https://github.com/antonillos/makevn"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/antonillos/makevn/releases/download/v0.8.0/makevn-v0.8.0-aarch64-apple-darwin.tar.gz"
    sha256 "5cb939a925a66704d96b11d252ba7f6f20e89213c4ef10dcac89bef878d45f53"
  else
    url "https://github.com/antonillos/makevn/releases/download/v0.8.0/makevn-v0.8.0-x86_64-apple-darwin.tar.gz"
    sha256 "e4246c8913cb82e5474d2a33632cfb7da7e6de359fe22bbe4865f7a0dae90376"
  end

  def install
    bin.install "bin/makevn"
    bin.install "bin/makevn-mcp"
    libexec.install "libexec/makevn"
    share.install "share/makevn"
  end

  def caveats
    <<~EOS
      makevn has been installed. To get started:

        makevn --help

      For MCP (Model Context Protocol) support, add to your client config:

      {
        "mcpServers": {
          "makevn": {
            "command": "#{HOMEBREW_PREFIX}/bin/makevn-mcp"
          }
        }
      }
    EOS
  end

  test do
    assert_match "makevn", shell_output("#{bin}/makevn --help")
    assert_path_exists bin/"makevn-mcp"
  end
end
