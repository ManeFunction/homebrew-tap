class KettleX2pCli < Formula
  include Language::Python::Virtualenv

  desc "Local control of the Xiaomi Smart Kettle 2 Pro"
  homepage "https://github.com/ManeFunction/kettle-x2p-cli"
  url "https://files.pythonhosted.org/packages/c9/74/de3ad8bb4b4f05da945f46462cdda66c4ffafd588e89b1bb18e85d03c77c/kettle_x2p_cli-1.4.3.tar.gz"
  sha256 "1699255c94227fd27fbe696f83e4b17d5b1b538f5ca00d060f2308728733b175"
  license "MIT"

  bottle do
    root_url "https://github.com/ManeFunction/homebrew-tap/releases/download/kettle-x2p-cli-1.4.3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9b4307a54388fe0093e342d8f0813ec83b108d78f7193db3eaaace9c92bc121a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "b687dd02db4e43938807a81b8d23026ff0f3ac4e07f6689390b9000228f680fe"
  end

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "kettle v#{version}", shell_output("#{bin}/kettle --version")
  end
end
