class Coveragecat < Formula
  desc "Official Coverage Cat CLI for discovery, MCP, and agent-operable API requests"
  homepage "https://www.coveragecat.com/developers/cli"
  url "https://github.com/Coverage-Cat/coveragecat-cli/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "492e90a3da1c11a54f730adbeada33747289a15e40a8620e91905d14991c1922"
  head "https://github.com/Coverage-Cat/coveragecat-cli.git", branch: "main"

  depends_on "node"

  def install
    pkgshare.install "bin", "lib", "package.json", "README.md"

    chmod 0o755, pkgshare/"bin/coveragecat.js"
    bin.install_symlink pkgshare/"bin/coveragecat.js" => "coveragecat"
  end

  test do
    help = shell_output("#{bin}/coveragecat help")
    assert_match "Official Coverage Cat CLI", help
    assert_match "coveragecat feedback", help
    assert_equal "0.1.4", shell_output("#{bin}/coveragecat version").strip
  end
end
