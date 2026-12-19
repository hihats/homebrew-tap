class CheckRubyVersions < Formula
  desc "Check Ruby runtimes and version pins on this Mac against security releases"
  homepage "https://github.com/hihats/dotfiles"
  url "https://github.com/hihats/dotfiles/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "f08b21e10d592363e575074dbdf5ebb56aa45a00bb588b227067dad2397c1ed6"
  license "MIT"
  head "https://github.com/hihats/dotfiles.git", branch: "master"

  depends_on "jq"
  uses_from_macos "curl"
  uses_from_macos "ruby"

  def install
    bin.install "check-ruby-versions.sh" => "check-ruby-versions"
  end

  test do
    ENV["RUBY_BRANCHES_URL"] = "file:///nonexistent"
    assert_match "failed to fetch", shell_output("#{bin}/check-ruby-versions 2>&1", 2)
  end
end
