class Rpack < Formula
  desc "Manage Bazel dependencies for Rattlex"
  homepage "https://rattlex.io/"
  url "https://github.com/chigwell/rpack/archive/5f132cccf55c76f990b5b8044de37881b553db92.tar.gz"
  version "0.3.0"
  sha256 "cedd0a52f06a2730d6c371003a516e43236641704d3fd8e45bab33418f228440"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "cargo")
  end

  test do
    assert_equal "rpack #{version}", shell_output("#{bin}/rpack --version").strip
    system bin/"rpack", "init", "--name", "demo"
    assert_path_exists testpath/"rattle.toml"
  end
end
