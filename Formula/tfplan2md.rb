class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.48.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.48.0/tfplan2md_1.48.0_macos-arm64.tar.gz"
      sha256 "29d7ad6ad92884b1ebb4162517f8bfc3e2aed909db48a0f6f1495731fabb20db"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.48.0/tfplan2md_1.48.0_linux-x64.tar.gz"
      sha256 "31e086e167dc5978fc1a40c752dfd7df1df5fdc8708fd9e2a4c56dd603660139"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.48.0/tfplan2md_1.48.0_linux-arm64.tar.gz"
      sha256 "d5f5a481eeb49bff3255a0c1ec3fb512f40d999924702589b2003d5acca06d4b"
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
