class ForgejoCli < Formula
  desc "CLI tool for interacting with Forgejo, with gh-style --attach"
  homepage "https://github.com/mm53bar/forgejo-cli"
  url "https://github.com/mm53bar/forgejo-cli/archive/refs/tags/v0.7.0-homelab.2.tar.gz"
  version "0.7.0-homelab.2"
  sha256 "31cb7edad67c641aa25eaa0254a5a840ab624ddb707131f65c51f263899e0697"
  license any_of: ["Apache-2.0", "MIT"]
  head "https://github.com/mm53bar/forgejo-cli.git", branch: "homelab"

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "openssl@4"

  conflicts_with "forgejo-cli", because: "both install `fj`"

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"fj", "completion")
  end

  test do
    assert_match "--attach", shell_output("#{bin}/fj pr comment --help")
  end
end
