class Relic < Formula
  desc "Memory for AI agents: local, fast, no model needed to store"
  homepage "https://github.com/ujj-exe/relic"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ujj-exe/relic/releases/download/v0.2.0/relic-aarch64-apple-darwin.tar.gz"
      sha256 "be301ba850a26c2727c3c7ee2c82a891c4e5ae6723b236ed6c8cbd2bb907ea82"
    end
    on_intel do
      url "https://github.com/ujj-exe/relic/releases/download/v0.2.0/relic-x86_64-apple-darwin.tar.gz"
      sha256 "9bbba59005d27d02bea94ce3f746ddcbb4bfa49fc71d2f5aadd2c8e1f3acc99a"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/ujj-exe/relic/releases/download/v0.2.0/relic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a2d48081bfb409382304c59b062c4aa484f58dfd431cf5d22a92fac828ed64d"
    end
    on_arm do
      url "https://github.com/ujj-exe/relic/releases/download/v0.2.0/relic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2601693f7d841aac88076d94582447998d293ecbb39ef11ec3cd1513c61e3af9"
    end
  end

  # Embedding model (Qwen3-Embedding-0.6B, Qwen's official 8-bit file). On by default on Apple Silicon, off elsewhere.
  resource "model" do
    url "https://huggingface.co/Qwen/Qwen3-Embedding-0.6B-GGUF/resolve/370f27d7550e0def9b39c1f16d3fbaa13aa67728/Qwen3-Embedding-0.6B-Q8_0.gguf"
    sha256 "06507c7b42688469c4e7298b0a1e16deff06caf291cf0a5b278c308249c3e439"
  end

  resource "tokenizer" do
    url "https://huggingface.co/Qwen/Qwen3-Embedding-0.6B/resolve/97b0c614be4d77ee51c0cef4e5f07c00f9eb65b3/tokenizer.json"
    sha256 "def76fb086971c7867b829c23a26261e38d9d74e02139253b38aeb9df8b4b50a"
  end

  def install
    bin.install "relic"
    models = share/"relic/models/qwen3-embedding-0.6b"
    resource("model").stage { models.install "Qwen3-Embedding-0.6B-Q8_0.gguf" => "model.gguf" }
    resource("tokenizer").stage { models.install "tokenizer.json" }
  end

  def caveats
    <<~EOS
      Connect relic to your agent:
        relic setup claude --hooks   # also: codex, cursor, opencode
      Meaning-based search: relic embed --status (switch with --on / --off)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/relic --version")
  end
end
