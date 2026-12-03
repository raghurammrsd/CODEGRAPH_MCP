class Codegraph < Formula
  include Language::Python::Virtualenv

  desc "Deterministic, local-first code graph engine and MCP server"
  homepage "https://pypi.org/project/codegraph-engine/3.0.3/"
  url "https://files.pythonhosted.org/packages/ca/f9/a833b1baf6faddfce782ddf4fa6cde7a3a3bb7db8bc70b4b11d028d4055a/codegraph_engine-3.0.3.tar.gz"
  sha256 "9b05dbbb6c623b86f75654db179f91e8ca5ad2492e3d39b28c030119c73741d8"
  version "3.0.3"
  license :cannot_represent

  depends_on "python@3.12"

  def install
    virtualenv_create(libexec, "python3.12")
    system libexec/"bin/pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"bin/codegraph"
  end

  test do
    system "#{bin}/codegraph", "--version"
  end
end
