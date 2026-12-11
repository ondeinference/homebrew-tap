# frozen_string_literal: true

# Homebrew formula for the Onde Inference CLI (`onde` binary).
class Onde < Formula
  desc 'Command-line interface for Onde Inference'
  homepage 'https://ondeinference.com'
  version '0.7.0'
  license 'MIT OR Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/ondeinference/onde-cli/releases/download/v0.7.0/onde-macos-arm64.tar.gz'
      sha256 '787a4ad64d3ae8eb0b73833487421fdd822b55421c4b0651dca0fde9e1c333c7'
    end
    on_intel do
      url 'https://github.com/ondeinference/onde-cli/releases/download/v0.7.0/onde-macos-amd64.tar.gz'
      sha256 'c6eafd12d11b02299fbc5a000fbbfaf44784d03a0d0fb0f68f9f9e659945004b'
    end
  end

  def install
    bin.install 'onde'
    # Apple Silicon archives carry the MLX Metal kernels; MLX looks for
    # them next to the binary.
    bin.install 'mlx.metallib' if File.exist?('mlx.metallib')
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onde --version", 1)
  end
end
