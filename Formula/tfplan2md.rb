class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.54.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.3/tfplan2md_1.54.3_macos-arm64.tar.gz"
      sha256 "31cee6c3087b71f2c71344f02b4a26d96d66f8122a0b7c51def75d84dd332bf3"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.3/tfplan2md_1.54.3_linux-x64.tar.gz"
      sha256 "14f754023a8a36e3291f430e8d809282a71bb3f8bdd5faaf0a89b7c219131e66"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.54.3/tfplan2md_1.54.3_linux-arm64.tar.gz"
      sha256 "018d48b063660d5815a2c97daf4d8384bb70359b55278bb586a5dc61f7b4c581"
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
