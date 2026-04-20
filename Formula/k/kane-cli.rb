class KaneCli < Formula
  desc "Browser automation powered by AI"
  homepage "https://www.lambdatest.com/kane-ai"
  url "https://registry.npmjs.org/@testmuai/kane-cli/-/kane-cli-0.2.4.tgz"
  sha256 "3d6a8de041035e5aa87da86be6b76c1f409723d7dcc7e60aace051cce9084fe5"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kane-cli --version")
    assert_match "USAGE", shell_output("#{bin}/kane-cli --help")
    assert_match "unknown command", shell_output("#{bin}/kane-cli notarealcmd 2>&1", 1)
  end
end
