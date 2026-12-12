class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.54.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.1/tfplan2md_1.54.1_macos-arm64.tar.gz"
      sha256 "5d11f31b7917051d21c27564669c13caff0e2a23c776bf789e9dafd2f0167c44"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.1/tfplan2md_1.54.1_linux-x64.tar.gz"
      sha256 "bae06b83cb75fd0f7fff726b2ab7cb6394af44c70b25d2f21d195663afe0c7c5"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.1/tfplan2md_1.54.1_linux-arm64.tar.gz"
      sha256 "60a011785b5fa22bd0c0cedde6c87a4969edb26e467a4c34ae0dc609b33b08db"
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
