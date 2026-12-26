class BeetleDesign < Formula
  include Language::Node::Shebang

  desc "Command for Beetle Design, a self-hosted design review workbench"
  homepage "https://github.com/beetlestance/beetle-design"
  url "https://github.com/beetlestance/beetle-design/releases/download/v0.55.0/beetle-design.mjs"
  sha256 "9d52d0eb17ff6817264bc4815af22ea8ebd190beaf70d7f0006be01789c50f23"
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
