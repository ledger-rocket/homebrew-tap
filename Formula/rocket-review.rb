class RocketReview < Formula
  include Language::Python::Virtualenv

  desc "Second-opinion code and plan reviews from Codex, Claude Code, or opencode"
  homepage "https://github.com/ledger-rocket/rocket-review"
  url "https://files.pythonhosted.org/packages/44/a2/a71031d8cd1cf17340f8c49d2a8715a6abf8c2923024ec6ea8ac2df76616/rocket_review-0.7.0.tar.gz"
  sha256 "c192909b5ab4e920899ad41bd62010f6a5cd89a98870f60c3fb33623bc77186a"
  license "Apache-2.0"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rr --version")
  end
end
