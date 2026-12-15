class CheckNodeVersions < Formula
  desc "Check Node.js runtimes and version pins on this Mac against security releases"
  homepage "https://github.com/hihats/dotfiles"
  url "https://github.com/hihats/dotfiles/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "99773bb1bac0a3d32c19ee2ba6f7a1739ab726d20b50252938ed896c6af474e7"
  license "MIT"
  head "https://github.com/hihats/dotfiles.git", branch: "master"

  depends_on "jq"
  uses_from_macos "curl"

  def install
    bin.install "check-node-versions.sh" => "check-node-versions"
  end

  test do
    ENV["NODE_RELEASE_INDEX_URL"] = "file:///nonexistent"
    assert_match "failed to fetch", shell_output("#{bin}/check-node-versions 2>&1", 2)
  end
end
