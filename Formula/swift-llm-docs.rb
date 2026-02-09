class SwiftLlmDocs < Formula
  desc "Generate LLM-friendly Markdown documentation from Swift package dependencies"
  homepage "https://github.com/unbtbl/swift-llm-docs"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/unbtbl/swift-llm-docs/releases/download/v0.1.4/swift-llm-docs-macos-arm64.tar.gz"
      sha256 "a671f41c51f98bfe56dc49f45e233ec090259e60c286dd78933ce0cb5056f469"
    end
  end

  def install
    bin.install "bin/swift-llm-docs"
    bin.install "bin/docc" => "swift-llm-docs-docc"
    (share/"swift-llm-docs/licenses/swift-llm-docs").install "licenses/swift-llm-docs/LICENSE"
    (share/"swift-llm-docs/licenses/swift-docc").install "licenses/swift-docc/LICENSE.txt"
    if File.exist?("licenses/swift-docc/NOTICE.txt")
      (share/"swift-llm-docs/licenses/swift-docc").install "licenses/swift-docc/NOTICE.txt"
    end
  end

  test do
    system bin/"swift-llm-docs", "--help"
  end
end
