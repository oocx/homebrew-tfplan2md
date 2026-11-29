class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.48.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.48.1/tfplan2md_1.48.1_macos-arm64.tar.gz"
      sha256 "90687a04dcbd54e7c0878ed336610327d4555fa36816b06f300245703089b50b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.48.1/tfplan2md_1.48.1_linux-x64.tar.gz"
      sha256 "c40ab04750b41ba4c07bd17460a6efed0407f4dcabc9afd278f82384c0ce726a"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.48.1/tfplan2md_1.48.1_linux-arm64.tar.gz"
      sha256 "4b7487aab1dd7c8cdbc60b583557d1335e12fccb61738f3b5aa06ac9aa6fd75e"
    end
  end

  def install
    bin.install "tfplan2md"
  end

  test do
    system "#{bin}/tfplan2md", "--version"
    system "#{bin}/tfplan2md", "--help"
  end
end
