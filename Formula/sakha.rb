class Sakha < Formula
  desc "Agent-first personal assistant runtime"
  homepage "https://github.com/Sakha-AI/Sakha"
  url "https://github.com/Sakha-AI/Sakha/releases/download/v0.0.1/sakha-0.0.1-py3-none-any.whl"
  version "0.0.1"
  sha256 "74699161a081e1569d4b49403e0460f6924960cc824254e365f4ecfecacdd320"
  license "Apache-2.0"

  depends_on "node"
  depends_on "uv"

  def install
    uv = Formula["uv"].opt_bin/"uv"
    system uv, "venv", libexec
    cp cached_download, buildpath/"sakha-0.0.1-py3-none-any.whl"
    system uv, "pip", "install", "--python", libexec/"bin/python", buildpath/"sakha-0.0.1-py3-none-any.whl"
    bin.install_symlink libexec/"bin/sakha"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sakha --version")
  end
end
