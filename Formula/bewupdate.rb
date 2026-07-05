class Bewupdate < Formula
  desc "System update that isn't"
  homepage "https://github.com/nomanfoundhere/bewupdate"
  url "https://github.com/nomanfoundhere/bewupdate/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "0284f4fdfa64f777c4be2376a0c258b2165da6a2f766ad0a946453df2626e7c2"
  license "MIT"

  def install
    bin.install "bewupdate"
    man1.install "bewupdate.1"
  end

  test do
    assert_match "bewupdate 2.1.0", shell_output("#{bin}/bewupdate --version")
  end
end
