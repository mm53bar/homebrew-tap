class ForgejoCli < Formula
  desc "CLI tool for interacting with Forgejo, with gh-style --attach"
  homepage "https://github.com/mm53bar/forgejo-cli"
  url "https://github.com/mm53bar/forgejo-cli/archive/refs/tags/v0.7.0-homelab.1.tar.gz"
  version "0.7.0-homelab.1"
  sha256 "e69c97725b659e5bb4012bd08d4b364709034d89a4988cb6d6f2a36e49d99d8b"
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
