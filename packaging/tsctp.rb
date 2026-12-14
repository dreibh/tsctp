class Tsctp < Formula
  desc "SCTP test tool for functionality and interoperability tests"
  homepage "https://www.nntb.no/~dreibh/tsctp/"
  url "https://www.nntb.no/~dreibh/tsctp/download/tsctp-0.8.8.tar.xz"
  sha256 "886e9bb4c19ac7a69a32cd262c421018f5a6ebd7b42aeb5802a24a2646bef924"
  license "BSD-3-Clause"

  depends_on "cmake" => :build
  depends_on :linux

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end
end
