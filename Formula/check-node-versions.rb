class CheckNodeVersions < Formula
  desc "Check Node.js runtimes and version pins on this Mac against security releases"
  homepage "https://github.com/hihats/dotfiles"
  url "https://github.com/hihats/dotfiles.git",
      tag:      "v0.1.0",
      revision: "c4cc262bf18957c711dc74f1c9f3a189c3fcc854"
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
