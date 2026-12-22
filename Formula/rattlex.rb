class Rattlex < Formula
  desc "Compile Rattlex programs on Apple Silicon and x86-64 Linux"
  homepage "https://github.com/chigwell/rattlex"
  url "https://github.com/chigwell/rattlex/archive/refs/tags/v0.0.3.tar.gz"
  sha256 "8489590d6cfedcf7f7d56f9ee30370a90b84d816fbc664c28c9919df4b1f0a37"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    resource "compiler" do
      url "https://github.com/chigwell/rattlex/releases/download/v0.0.3/rattlex-macos-arm64.tar.gz"
      sha256 "bd7e06c0ba19dddf9b32fb5864402bdf2432bc1e849eca9a0df8ed54d00da214"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    resource "compiler" do
      url "https://github.com/chigwell/rattlex/releases/download/v0.0.3/rattlex-linux-x86_64.tar.gz"
      sha256 "4b0f83b8ff1b051fb1b3a375287e5ba56db4d4ecb7ecbf3320ab421eaadcb825"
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
  end

  test do
    assert_match "usage: rattlex", shell_output("#{bin}/rattlex --help")
    (testpath/"hello.rt").write 'fn main() { println!("hello"); }'
    lib = libexec/"library"
    system bin/"rattlex", "build", "--unproved",
           "--crate-name", "app", "--output", "hello", "--library-crates", "core,os,global,access,alloc,heap,std",
           "core=#{lib}/core/src/lib.rt", "os=#{lib}/os/src/lib.rt,core", "global=#{lib}/global/src/lib.rt,core",
           "access=#{lib}/access/src/lib.rt,core,os", "alloc=#{lib}/alloc/src/lib.rt,core,global",
           "heap=#{lib}/heap/src/lib.rt,core,os,access,alloc", "std=#{lib}/std/src/lib.rt,core,os,access,heap,global,alloc",
           "app=hello.rt,core,os,std"
    assert_equal "hello", shell_output("./hello").strip
  end
end
