class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.53.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.53.1/tfplan2md_1.53.1_macos-arm64.tar.gz"
      sha256 "14ec091bf73c4f9126ed0b4ba16c4e94a5f41494e9948fffc5c032c634f5e774"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.53.1/tfplan2md_1.53.1_linux-x64.tar.gz"
      sha256 "f808b27663434e144c8123cb62a22cd68ec53404eb0d2a98ba55bb28841565b1"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.53.1/tfplan2md_1.53.1_linux-arm64.tar.gz"
      sha256 "4240ac4bc9b9860a33550ddea17c64ad7b0a22f41055038c529f5f1e10c2ed17"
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
