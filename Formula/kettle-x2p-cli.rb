class KettleX2pCli < Formula
  include Language::Python::Virtualenv

  desc "Local control of the Xiaomi Smart Kettle 2 Pro"
  homepage "https://github.com/ManeFunction/kettle-x2p-cli"
  url "https://files.pythonhosted.org/packages/31/a2/aa71ca9a103eac803352d1a9fa197e481249ba4392d741cda90dd89f3311/kettle_x2p_cli-1.4.2.tar.gz"
  sha256 "8b01ac149b5b6feb6adf7ad4cc069b3ff450ce1235448e2ad3e15ccb3681060d"
  license "MIT"

  bottle do
    root_url "https://github.com/ManeFunction/homebrew-tap/releases/download/kettle-x2p-cli-1.4.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "994068d48bfeaa662d3bce844b69e793ae634f57f14fca9be0c2ae9e77ab6d43"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b784ebd606d26f62a5c9ceb0c1fd5aa631e70173f5ee7ecc48fab81fe78a7c7a"
  end

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "kettle v#{version}", shell_output("#{bin}/kettle --version")
  end
end
