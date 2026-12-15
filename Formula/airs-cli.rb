# airs-cli 9.3.0, rendered by scripts/homebrew-formula.sh from packaging/homebrew/airs-cli.rb.in.
class AirsCli < Formula
  desc "Native Rust CLI for Prisma AIRS"
  homepage "https://crates.io/crates/airs-cli"
  url "https://crates.io/api/v1/crates/airs-cli/9.3.0/download"
  sha256 "143278c2cfbf20ce891bc19f1678daca287cb8db24d4e9c843d07104cf9826aa"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bin", "airs", *std_cargo_args
    # The TypeScript CLI's name (from 8.0) and the 1.x compatibility name.
    bin.install_symlink "airs" => "airs-cli"
    bin.install_symlink "airs" => "airs-cli-rs"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/airs --version").strip
    assert_equal version.to_s, shell_output("#{bin}/airs-cli --version").strip
    assert_equal version.to_s, shell_output("#{bin}/airs-cli-rs --version").strip
    ENV["AIRS_CLI_CONFIG_DIR"] = (testpath/"store").to_s
    assert_equal "[]", shell_output("#{bin}/airs tenant list --output json").strip
  end
end
