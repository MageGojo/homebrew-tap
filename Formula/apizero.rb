class Apizero < Formula
  desc "极数本源 ApiZero 平台全部接口的命令行工具：一个 Key，一行命令"
  homepage "https://github.com/MageGojo/apizero-kit"
  url "https://github.com/MageGojo/apizero-kit/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "6d4cc6019dc1b06627b5d412ade4aed43e8b6637c4039eb93f811dd74a563232"
  license "MIT"

  depends_on "node"

  def install
    # 纯 Node.js、零运行时依赖，直接把源码装到 libexec
    libexec.install "bin", "src", "registry.json", "README.md"
    (bin/"apizero").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/apizero.js" "$@"
    SH
  end

  test do
    assert_match "apizero", shell_output("#{bin}/apizero --version")
  end
end
