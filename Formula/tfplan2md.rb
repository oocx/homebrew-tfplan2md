class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.49.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.49.0/tfplan2md_1.49.0_macos-arm64.tar.gz"
      sha256 "6526682b03f991804bd29d117edca9b2073ec7800efce7bd2ad79d7de55c1d64"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.49.0/tfplan2md_1.49.0_linux-x64.tar.gz"
      sha256 "e8b8591cd1fc10ed493b9f2cc7ac83d32fd956bb664dea2b20069295a2bcfef4"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.49.0/tfplan2md_1.49.0_linux-arm64.tar.gz"
      sha256 "fa732be1ef3dba588f0314ed44f78552161fa2d00c08929e6d240be43778ac84"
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
