class RocketReview < Formula
  include Language::Python::Virtualenv

  desc "Second-opinion code and plan reviews from Codex, Claude Code, or opencode"
  homepage "https://github.com/ledger-rocket/rocket-review"
  url "https://files.pythonhosted.org/packages/f3/42/3608cc1bc8a7a594f50391aa84927e998775cbc2cf89aeaa9a3a5cc45b42/rocket_review-0.8.0.tar.gz"
  sha256 "c796233974dc09aaf0afeb09d4e2c5d154a8f7f59be751d17d136c3c57ed8901"
  license "Apache-2.0"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rr --version")
  end
end
