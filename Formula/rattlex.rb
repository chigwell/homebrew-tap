class Rattlex < Formula
  desc "Check local prerequisites for the Rattle compiler"
  homepage "https://rattlex.io/"
  url "https://registry.npmjs.org/rattlex/-/rattlex-0.0.1.tgz"
  sha256 "3f42911ce9ca29a015bf8fdeb74cdb7df3734eb4e5a354b7db923bd8f71c4be6"

  def install
    bin.install "bin/doctor.sh" => "rattlex"
  end

  test do
    assert_equal "rattlex #{version}", shell_output("#{bin}/rattlex --version").strip
    assert_match "rattlex doctor", shell_output("#{bin}/rattlex --help")
    ENV["RATTLE_BIN"] = testpath/"missing-compiler"
    assert_match "RATTLE_BIN", shell_output("#{bin}/rattlex doctor", 1)
  end
end
