class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.52.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.52.0/tfplan2md_1.52.0_macos-arm64.tar.gz"
      sha256 "d30a51b53081b29ce474880b67b3ec68738547d17ed595bdee82639ae9969436"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.52.0/tfplan2md_1.52.0_linux-x64.tar.gz"
      sha256 "4b4d9ed592131c570aa817d1d3131b0eefe52fc6698fe4b9c98aa201fc06f49a"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.52.0/tfplan2md_1.52.0_linux-arm64.tar.gz"
      sha256 "c34c8b3d39cc77e97bff66bed80941e0b8c7ec307e4997341ea6f6ad6c711472"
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
