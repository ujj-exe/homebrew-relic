class Relic < Formula
  desc "Memory for AI agents: local, fast, no model needed to store"
  homepage "https://github.com/ujj-exe/relic"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/ujj-exe/relic/releases/download/v0.1.0/relic-aarch64-apple-darwin.tar.gz"
      sha256 "4054746756f4d94bfbc2ba34cbe9b6e5c73dd4bd261b0ad5665e70f79339ec44"
    end
    on_intel do
      url "https://github.com/ujj-exe/relic/releases/download/v0.1.0/relic-x86_64-apple-darwin.tar.gz"
      sha256 "2fae827b4bebb39f9a116b075cdd5e5ec8fe4e4fddf84017249e87d2ba56e299"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/ujj-exe/relic/releases/download/v0.1.0/relic-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55a802c4b8b863cc345bb81950cba6f0e44c9f44a347df11e95ae147cfa83a2d"
    end
    on_arm do
      url "https://github.com/ujj-exe/relic/releases/download/v0.1.0/relic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e396a42f88acd186c0d060984b82cac253ecc16a9a61eaaf16b219aacfb27227"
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
