class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.54.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.4/tfplan2md_1.54.4_macos-arm64.tar.gz"
      sha256 "d6fedae77930f88ad265abdf8403dab4a5f2c772365cd8795672ca8b0cf8f750"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.4/tfplan2md_1.54.4_linux-x64.tar.gz"
      sha256 "5f1a402c90f1b7002e250ec35366c38fc6c0b1acf07f53727c27638a4024c632"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.4/tfplan2md_1.54.4_linux-arm64.tar.gz"
      sha256 "fa73ec08fbeaec188ffa64fc3b4107a334d70e8f97734e5a50e7a9b7f2b87b23"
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
