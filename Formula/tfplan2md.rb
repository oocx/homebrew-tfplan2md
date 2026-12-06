class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.53.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.53.0/tfplan2md_1.53.0_macos-arm64.tar.gz"
      sha256 "38ca52765e45fbdc29cea5396fb3072fad9857d50a7ade38f4d23b4385d05caa"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.53.0/tfplan2md_1.53.0_linux-x64.tar.gz"
      sha256 "537c366d6f765919fae6e7846a9c71075bf07d8171bee735b4413f48073e1ea4"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.53.0/tfplan2md_1.53.0_linux-arm64.tar.gz"
      sha256 "a8e38794e66aef71813ede05735082278cf58d3e947c577c1e8dc59db542dcb1"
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
