class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.50.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.50.0/tfplan2md_1.50.0_macos-arm64.tar.gz"
      sha256 "0976dcd6b9d4a1b42b16c0f53cd5f32c575c8e33d2d131f4918caf65b003d69c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.50.0/tfplan2md_1.50.0_linux-x64.tar.gz"
      sha256 "6a7774559ab519f6ba0a5b646c59635f2d02d085f95b827477790deec6af64ef"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.50.0/tfplan2md_1.50.0_linux-arm64.tar.gz"
      sha256 "1684e090fa093d115727fc0c5e2f5ec52ee9346f72e033d1079fbc00ef34eb2b"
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
