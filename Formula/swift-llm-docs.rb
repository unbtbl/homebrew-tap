class SwiftLlmDocs < Formula
  desc "Generate LLM-friendly Markdown documentation from Swift package dependencies"
  homepage "https://github.com/unbtbl/swift-llm-docs"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/unbtbl/swift-llm-docs/releases/download/v0.1.1/swift-llm-docs-macos-arm64.tar.gz"
      sha256 "0afb30b41ffbb898d60e00f2bbb934faac4be51d1f78eede305b6937b8d44dcc"
    end
  end

  def install
    bin.install "bin/swift-llm-docs"
    bin.install "bin/docc" => "swift-llm-docs-docc"
    (share/"swift-llm-docs/licenses/swift-llm-docs").install "licenses/swift-llm-docs/LICENSE"
    (share/"swift-llm-docs/licenses/swift-docc").install "licenses/swift-docc/LICENSE.txt"
    (share/"swift-llm-docs/licenses/swift-docc").install "licenses/swift-docc/NOTICE.txt"
  end

  test do
    system bin/"swift-llm-docs", "--help"
  end
end
