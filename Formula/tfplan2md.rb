class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.49.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.49.1/tfplan2md_1.49.1_macos-arm64.tar.gz"
      sha256 "c663a489d5c4ba45c4b7876048babdbd4dc9222513c2380fb155b074019c4b3f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.49.1/tfplan2md_1.49.1_linux-x64.tar.gz"
      sha256 "843e3dacd6689d9590b3863f4f8846069c1a4fcb2e8511599280662abe47cf82"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.49.1/tfplan2md_1.49.1_linux-arm64.tar.gz"
      sha256 "a68adfee7772d808016368daa28a832040cb3546df131b49c5616f679a318ce1"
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
