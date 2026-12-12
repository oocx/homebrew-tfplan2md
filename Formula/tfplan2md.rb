class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.54.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.2/tfplan2md_1.54.2_macos-arm64.tar.gz"
      sha256 "b24d988a955b7688543d996269aec0c9e17a114d2f70be7bc0d8f22cc6d2da1f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.2/tfplan2md_1.54.2_linux-x64.tar.gz"
      sha256 "2153f45152ceb4ac41b0b86fe0ad05ae81148b30b7294a105ba4f5f00ba01317"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.2/tfplan2md_1.54.2_linux-arm64.tar.gz"
      sha256 "d1e3ecb5da79cbc0e248cbde7256cb34919629117bbc786ce2d21e137b5d7a43"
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
