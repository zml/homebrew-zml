class Smi < Formula
  desc "Monitor accelerator device metrics"
  homepage "https://zml.ai"
  url "https://mirror.zml.ai/zml-smi/v0.4.0/zml-smi-v0.4.0-macos-arm64.tar.zst"
  version "0.4.0"
  sha256 "f6b9a28b1fdf83fe082805dca81264d9babdcb0526f77155e6f57050bcdc9abd"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    libexec.install "zml-smi", "zml-smi.runfiles"
    (bin/"zml-smi").write_env_script libexec/"zml-smi", RUNFILES_DIR: libexec/"zml-smi.runfiles"
  end

  test do
    assert_match "--prometheus-listen", shell_output("#{bin}/zml-smi --help 2>&1")
  end
end
