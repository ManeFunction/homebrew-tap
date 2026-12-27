class KettleX2pCli < Formula
  include Language::Python::Virtualenv

  desc "Local control of the Xiaomi Smart Kettle 2 Pro"
  homepage "https://github.com/ManeFunction/kettle-x2p-cli"
  url "https://files.pythonhosted.org/packages/3a/cd/07af62fd15ede42d4bce5dda8bbe6f80c0c21056e791126aa54b5d2e3326/kettle_x2p_cli-1.4.4.tar.gz"
  sha256 "aed911b10f05b6ed947cb4788cbfdfccfda5897ed61d9288c16f9ca4de7c6839"
  license "MIT"

  bottle do
    root_url "https://github.com/ManeFunction/homebrew-tap/releases/download/kettle-x2p-cli-1.4.4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a181759666888abbd08cc2068ec8ce9470d2dd00bfa547956cc3cfee00725d24"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "93424d0b0b3f084eb991b9b3bfbdf2f1f5cd313eff6a39e424443055f05faa75"
  end

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "kettle v#{version}", shell_output("#{bin}/kettle --version")
  end
end
