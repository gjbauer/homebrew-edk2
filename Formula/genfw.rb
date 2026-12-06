class Genfw < Formula
  desc "EDK II firmware image generation and conversion utility"
  homepage "https://github.com/tianocore/edk2"
  url "https://github.com/tianocore/edk2/archive/refs/tags/edk2-stable202511.tar.gz"
  version "202511"
  sha256 "d919b0344afbd9ea16d757f99919860e26acc1e9246fff743e684128c2f04dd3"
  license "BSD-2-Clause-Patent"

  head "https://github.com/tianocore/edk2.git", branch: "master"

  depends_on "make" => :build

  def install
    cd "BaseTools/Source/C" do
      system "gmake", "GenFw",
             "CC=#{ENV.cc}",
             "CXX=#{ENV.cxx}",
             "AR=ar"

      bin.install "bin/GenFw"
    end
  end

  test do
    assert_match "GenFw", shell_output("#{bin}/GenFw --version")
  end
end
