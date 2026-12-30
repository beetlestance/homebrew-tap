class BeetleDesign < Formula
  include Language::Node::Shebang

  desc "Command for Beetle Design, a self-hosted design review workbench"
  homepage "https://github.com/beetlestance/beetle-design"
  url "https://github.com/beetlestance/beetle-design/releases/download/v0.99.1/beetle-design.mjs"
  sha256 "8e5508389e618a0df05484fdfccad533c8c58fcd9a304202b01a281f7ebb4796"
  license "MIT"

  depends_on "node"

  def install
    bin.install "beetle-design.mjs" => "beetle-design"
    rewrite_shebang detected_node_shebang, bin/"beetle-design"
  end

  def caveats
    <<~EOS
      Sign in to your installation once; the command remembers its address:
        beetle-design login https://design.example.com
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beetle-design --version")
  end
end
