class SmartleadCli < Formula
  desc "Unofficial CLI and AI agent for the Smartlead API"
  homepage "https://github.com/arrrgr/smartlead-cli-sdk-oss"
  url "https://github.com/arrrgr/smartlead-cli-sdk-oss/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c8662fbdb377a982b45679ca8f79b41300cdaea58ee29b1460ef9f82a2bb5782"
  license "MIT"

  depends_on "python@3.11"

  def install
    python3 = Formula["python@3.11"].opt_bin/"python3.11"
    venv = libexec/"venv"
    system python3, "-m", "venv", venv
    system "#{venv}/bin/pip", "install", "--upgrade", "pip", "--quiet"
    system "#{venv}/bin/pip", "install",
      "httpx>=0.27",
      "pydantic>=2.0",
      "typer>=0.12",
      "rich>=13.0",
      "anthropic>=0.40",
      "python-dotenv>=1.0",
      "--quiet"
    system "#{venv}/bin/pip", "install", ".", "--no-deps", "--quiet"
    bin.install_symlink "#{venv}/bin/smartlead"
  end

  test do
    system "#{bin}/smartlead", "--help"
  end
end
