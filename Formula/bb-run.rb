class BbRun < Formula
  include Language::Python::Virtualenv

  desc "Run Bitbucket Pipelines locally in Docker or on your host"
  homepage "https://github.com/karlhillx/bb-run"
  url "https://files.pythonhosted.org/packages/a4/e1/6b30d5c6a644396011bdff97116cc55ed26aaaf7e077aa496723b66ea28d/bb_run-1.2.0.tar.gz"
  sha256 "b2442d8aca75ade6f8455795417eb82a88dc6ba6b052e8ba62fe4c598feedcfc"
  license "MIT"

  depends_on "libyaml"
  depends_on "python@3.13"

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz"
    sha256 "d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "bb-run #{version}", shell_output("#{bin}/bb-run --version")

    (testpath/"bitbucket-pipelines.yml").write <<~YAML
      pipelines:
        default:
          - step:
              name: hello
              script:
                - echo hi
    YAML
    assert_match "Valid", shell_output("#{bin}/bb-run --validate")
    assert_match "default", shell_output("#{bin}/bb-run --list-targets")
  end
end
