class Pax < Formula
  desc "Capability-aware terminal client for Pydantic AI agents"
  homepage "https://github.com/pydantic/pydantic-ai/tree/main/src/pydantic_ai_pax"
  url "https://files.pythonhosted.org/packages/c2/09/09bd995664370998733dc3f7f1f0ad02d431df18907986abf6ff2e4ae829/pydantic_ai_pax-0.77.0.tar.gz"
  sha256 "8dda3c996101e85d067c0de3d61f89a6b8db6734fe86c44470261d9e94bea8c3"
  license "MIT"

  depends_on "uv" => :build
  depends_on "python@3.13"

  def install
    # Installs the same wheels as `uv tool install pydantic-ai-pax`, the documented install.
    ENV["UV_CACHE_DIR"] = buildpath/".uv-cache"
    ENV["UV_NO_CONFIG"] = "1"
    ENV["UV_PYTHON_DOWNLOADS"] = "never"
    system "uv", "venv", "--python", formula_opt_libexec("python@3.13")/"bin/python", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", "pydantic-ai-pax==#{version}"
    bin.install_symlink libexec/"bin/pax", libexec/"bin/pydantic-ai-pax"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pax --version")
  end
end
