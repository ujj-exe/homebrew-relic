class Relic < Formula
  desc "Memory for AI agents: local, fast, no model needed to store"
  homepage "https://github.com/ujj-exe/relic"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ujj-exe/relic/releases/download/v0.3.0/relic-aarch64-apple-darwin.tar.gz"
      sha256 "490ca6cc2c10ace041c11a9fb74b65d71e574c09882ca9eee89e50f8ff082013"
    end
    on_intel do
      url "https://github.com/ujj-exe/relic/releases/download/v0.3.0/relic-x86_64-apple-darwin.tar.gz"
      sha256 "3910546027748d870e86348cde3689a50baa4deeafdab8c1f80e040ca29605e0"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/ujj-exe/relic/releases/download/v0.3.0/relic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "571c11ec17aa0e8807f3dd65dca4d34c05c2fcf7eac30f3f4e65f54e811a74f3"
    end
    on_arm do
      url "https://github.com/ujj-exe/relic/releases/download/v0.3.0/relic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c44d0e0fbb39a6f5c7161562fe6a2043a43a33bf964b121513ae16bf17840dc2"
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
