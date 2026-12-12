class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.54.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.0/tfplan2md_1.54.0_macos-arm64.tar.gz"
      sha256 "85c52650267facc0585a3907507fd5ab1f5d911db13d75a7d9a9d6cbe9c123af"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.0/tfplan2md_1.54.0_linux-x64.tar.gz"
      sha256 "7d3b47dec5cb7c6df54d31485d96523c5f2adbe29904b445c627234460dedfd9"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.0/tfplan2md_1.54.0_linux-arm64.tar.gz"
      sha256 "02b891a07e13109cd54ff1d1f07e6da64bb73733a16f5a3f57e21ca5ef91b168"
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
