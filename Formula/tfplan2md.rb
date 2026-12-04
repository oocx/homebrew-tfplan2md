class Tfplan2md < Formula
  desc "Convert Terraform plan JSON files into human-readable Markdown reports"
  homepage "https://github.com/oocx/tfplan2md"
  license "MIT"
  version "1.51.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.51.0/tfplan2md_1.51.0_macos-arm64.tar.gz"
      sha256 "198e5e2172fe9c1931a513049bcc09996063cfeda3463b4c174ee251cd092aeb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.51.0/tfplan2md_1.51.0_linux-x64.tar.gz"
      sha256 "ca687263c193198b42eb3feff6bce64a26637c56488c8cb1d6048c3bf64e8ac7"
    elsif Hardware::CPU.arm?
      url "https://github.com/oocx/tfplan2md/releases/download/v1.51.0/tfplan2md_1.51.0_linux-arm64.tar.gz"
      sha256 "d573bfa93bd23d5d36d239bc1374bd23e9150217d13bdcb424bb6dfc5fabc0e6"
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
