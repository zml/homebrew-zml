class Llmd < Formula
  desc "ZML's high-performance, OpenAI-compatible LLM server"
  homepage "https://zml.ai"
  url "https://mirror.zml.ai/llmd/llmd/llmd-macos-2026.12.0-arm64.tar.zst"
  version "2026.12.0"
  sha256 "2de8eced9dab51551b3f10d8bc9429cd45e8bb95779c487caab71f92ec0da68d"
  version_scheme 1

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    libexec.install "llmd", "llmd.runfiles"
    (bin/"llmd").write_env_script libexec/"llmd", RUNFILES_DIR: libexec/"llmd.runfiles"
  end

  def caveats
    <<~'EOS'
      llmd runs on the Apple Silicon GPU via Metal.

      Start the server with a local model repository:
        llmd --model=/path/to/model --model-name=local-model --token-batch-size=512 --max-context-len=2048 --batch-size=1

      Then send a request to the OpenAI-compatible endpoint:
        curl http://localhost:8000/v1/chat/completions \
          -H 'Content-Type: application/json' \
          -d '{"model": "local-model",
               "messages": [{"role": "user", "content": "Hello!"}]}'

      To enable speculative decoding, pass:
        --speculative-drafter-model=/path/to/drafter-model
      The drafter must be compatible with the target model.
    EOS
  end

  test do
    assert_match "Usage: llmd", shell_output("#{bin}/llmd --help 2>&1")
  end
end
