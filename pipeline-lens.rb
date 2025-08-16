class PipelineLens < Formula
  include Language::Python::Virtualenv

  desc "Boost your debug process of CodePipeline."
  homepage "https://github.com/Jimon-s/pipeline-lens"
  url "https://github.com/Jimon-s/pipeline-lens/archive/refs/tags/v1.0.1.tar.gz"
  version "v1.0.1"
  sha256 "26b49fb3e640291156336907937db7850ea614ff302e316c399be2b780c3e9f0"
  license "MIT"

  depends_on "python@3.13"

  resource "boto3" do
    url "https://files.pythonhosted.org/packages/1c/92/3ffa75ed0594ef289dde3dde9e1d62a496515313f11caee499a5dfd2241d/boto3-1.40.11.tar.gz"
    sha256 "0c03da130467d51c6b940d19be295c56314e14ce0f0464cc86145e98d3c9e983"
  end

  resource "boto3-stubs" do
    url "https://files.pythonhosted.org/packages/f8/90/2f497e8c10bb26d8da01c07336afc546899a65d760e595e70a4a72a7ef51/boto3-stubs-1.19.5.tar.gz"
    sha256 "f74beb704dbdffc2ddf4891bab2506af3b0419a10862a77a0f33471278c2a002"
  end

  resource "botocore" do
    url "https://files.pythonhosted.org/packages/22/de/17d672eac6725da49bd5832e3bd2f74c4d212311cd393fd56b59f51a4e86/botocore-1.34.162.tar.gz"
    sha256 "adc23be4fb99ad31961236342b7cbf3c0bfc62532cd02852196032e8c0d682f3"
  end

  resource "botocore-stubs" do
    url "https://files.pythonhosted.org/packages/5d/17/39af87b33ec9ae1feaada453e4a2a6fc7258601d277c351658f378ba4519/botocore-stubs-1.22.5.tar.gz"
    sha256 "0664847fc1700fb9d7bde52e2927e0fb1a441695b31821daf1df3f0bc5003a3a"
  end

  resource "jmespath" do
    url "https://files.pythonhosted.org/packages/3c/56/3f325b1eef9791759784aa5046a8f6a1aff8f7c898a2e34506771d3b99d8/jmespath-0.10.0.tar.gz"
    sha256 "b85d0567b8666149a93172712e68920734333c0ce7e89b78b3e987f71e5ed4f9"
  end

  resource "mypy-boto3-codepipeline" do
    url "https://files.pythonhosted.org/packages/a9/05/f834e428af7ceae0629559fbd0305b29232fd03443da14edcbec628cd0eb/mypy-boto3-codepipeline-1.19.5.tar.gz"
    sha256 "785e5ad9e8a9691bc01b45124e3d11e3b7117a5f8a2eea0d1c57595eb3d9b2f3"
  end

  resource "mypy-boto3-logs" do
    url "https://files.pythonhosted.org/packages/f4/02/85e8149265857377ecf0f114e4d5b083942e2baadb73091716811998ceff/mypy-boto3-logs-1.19.5.tar.gz"
    sha256 "c14fa9f5c97ba290e5321cbdd7471a366677fab05d3fd99323cd1a84a3a13630"
  end

  resource "python-dateutil" do
    url "https://files.pythonhosted.org/packages/4c/c4/13b4776ea2d76c115c1d1b84579f3764ee6d57204f6be27119f13a61d0a9/python-dateutil-2.8.2.tar.gz"
    sha256 "0123cacc1627ae19ddf3c27a5de5bd67ee4586fbdd6440d9748f8abb483d3e86"
  end

  resource "s3transfer" do
    url "https://files.pythonhosted.org/packages/88/ef/4d1b3f52ae20a7e72151fde5c9f254cd83f8a49047351f34006e517e1655/s3transfer-0.5.0.tar.gz"
    sha256 "50ed823e1dc5868ad40c8dc92072f757aa0e653a192845c94a3b676f4a62da4c"
  end

  resource "six" do
    url "https://files.pythonhosted.org/packages/94/e7/b2c673351809dca68a0e064b6af791aa332cf192da575fd474ed7d6f16a2/six-1.17.0.tar.gz"
    sha256 "ff70335d468e7eb6ec65b95b99d3a2836546063f63acc5171de367e834932a81"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/ed/12/c5079a15cf5c01d7f4252b473b00f7e68ee711be605b9f001528f0298b98/typing_extensions-3.10.0.2.tar.gz"
    sha256 "49f75d16ff11f1cd258e1b988ccff82a3ca5570217d7ad8c5f48205dd99a677e"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/80/be/3ee43b6c5757cabea19e75b8f46eaf05a2f5144107d7db48c7cf3a864f73/urllib3-1.26.7.tar.gz"
    sha256 "4987c65554f7a2dbf30c18fd48778ef124af6fab771a377103da0585e2336ece"
  end

  def install
    virtualenv_install_with_resources

    # Install zsh completion
    output = Utils.safe_popen_read("cat", "#{buildpath}/completions/zsh_completion")
    (zsh_completion/"_pipeline-lens").write output
  end

end
