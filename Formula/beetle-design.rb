class BeetleDesign < Formula
  include Language::Node::Shebang

  desc "Command for Beetle Design, a self-hosted design review workbench"
  homepage "https://github.com/beetlestance/beetle-design"
  url "https://github.com/beetlestance/beetle-design/releases/download/v0.84.0/beetle-design.mjs"
  sha256 "72a3b857921b1fcef7b0df7a156835bf1fc40ab3ff375fbfb4356bd5923de699"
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
