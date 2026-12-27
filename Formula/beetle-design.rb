class BeetleDesign < Formula
  include Language::Node::Shebang

  desc "Command for Beetle Design, a self-hosted design review workbench"
  homepage "https://github.com/beetlestance/beetle-design"
  url "https://github.com/beetlestance/beetle-design/releases/download/v0.72.0/beetle-design.mjs"
  sha256 "7aa8cd67a5b62ab832247260cc39df68b17ab07ae4e0297b704243265a19a985"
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
