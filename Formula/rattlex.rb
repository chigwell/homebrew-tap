class Rattlex < Formula
  desc "Compile Rattlex programs on Apple Silicon and x86-64 Linux"
  homepage "https://github.com/chigwell/rattlex"
  url "https://github.com/chigwell/rattlex/archive/refs/tags/v0.0.4.tar.gz"
  sha256 "df462ed8f6a0bd5d1fba23308c4f39ce3913ee820c8cae0dd4a04c8a03d12bb5"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    resource "compiler" do
      url "https://github.com/chigwell/rattlex/releases/download/v0.0.4/rattlex-macos-arm64.tar.gz"
      sha256 "1976745c835a983f577b5c2b9b44cb6b707a18ce14d69652c48e5e4f2b60717f"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    resource "compiler" do
      url "https://github.com/chigwell/rattlex/releases/download/v0.0.4/rattlex-linux-x86_64.tar.gz"
      sha256 "a8b5bfe064a2244eb744975bcacfc3de28ee2e5c377c1287b8e2bbe94195929b"
    end
  end

  def install
    odie "Rattlex requires AVX2 on Linux" if OS.linux? && !File.read("/proc/cpuinfo").match?(/\bavx2\b/)

    libexec.install "rattlex/library"
    resource("compiler").stage do
      (libexec/"build").install "rattlex"
      (libexec/"build").install "libantt_facade.dylib" if OS.mac?
      pkgshare.install "NOTICE", "licenses"
    end
    bin.install_symlink libexec/"build/rattlex"
    system bin/"rattlex", "prepare" if OS.mac?
  end

  test do
    assert_match "usage: rattlex", shell_output("#{bin}/rattlex --help")
    (testpath/"hello.rt").write 'fn main() { println!("hello"); }'
    system bin/"rattlex", "build", "hello.rt"
    assert_equal "hello", shell_output("./hello").strip
    assert_equal "hello", shell_output("#{bin}/rattlex run hello.rt").strip
  end
end
