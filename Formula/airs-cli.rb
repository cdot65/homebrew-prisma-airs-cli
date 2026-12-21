# airs-cli 9.8.1, rendered by scripts/homebrew-formula.sh from packaging/homebrew/airs-cli.rb.in (https://git.cdot.io/cdot.io/prisma-airs-cli).
class AirsCli < Formula
  desc "Native Rust CLI for Prisma AIRS"
  homepage "https://crates.io/crates/airs-cli"
  url "https://crates.io/api/v1/crates/airs-cli/9.8.1/download"
  sha256 "3580010105d9ab3094758f4385646315a3c1b7c937cd1527772d19104a3cee0c"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bin", "airs", *std_cargo_args
    # The TypeScript CLI's name (from 8.0), the 1.x compatibility name, and the SCM alias.
    bin.install_symlink "airs" => "airs-cli"
    bin.install_symlink "airs" => "airs-cli-rs"
    bin.install_symlink "airs" => "scm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/airs --version").strip
    assert_equal version.to_s, shell_output("#{bin}/airs-cli --version").strip
    assert_equal version.to_s, shell_output("#{bin}/airs-cli-rs --version").strip
    assert_equal version.to_s, shell_output("#{bin}/scm --version").strip
    ENV["AIRS_CLI_CONFIG_DIR"] = (testpath/"store").to_s
    assert_equal "[]", shell_output("#{bin}/airs tenant list --output json").strip
  end
end
