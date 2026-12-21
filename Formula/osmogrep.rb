class Osmogrep < Formula
  desc "Terminal coding agent with local models and multi-agent collaboration"
  homepage "https://osmogrep.com"
  license "MIT"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/kaushal07wick/OsmoGrep/releases/download/v0.4.13/osmogrep-aarch64-apple-darwin.tar.gz"
      sha256 "7594beb41e0cc88fa8851bc8b8de5b86da47cb137486f465c7ff007c125ffd0f"
    end
  end

  on_linux do
    depends_on "alsa-lib"
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/kaushal07wick/OsmoGrep/releases/download/v0.4.13/osmogrep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f4f1feb3ebdd2494b9c1de7d25bab0ad95610b3328773b5afe38d40fbd4383a"
    end
  end

  def install
    if OS.linux?
      libexec.install "osmogrep"
      (bin/"osmogrep").write_env_script libexec/"osmogrep",
        LD_LIBRARY_PATH: "#{formula_opt_lib("alsa-lib")}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
    else
      bin.install "osmogrep"
    end
  end

  def caveats
    <<~EOS
      Start OsmoGrep in a project directory, then use /login or configure your model.
      Local models and API keys work without an OsmoGrep account.

      Update with: brew upgrade kaushal07wick/tap/osmogrep
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/osmogrep --version")
    assert_match "terminal coding agent", shell_output("#{bin}/osmogrep --help")
  end
end
