# frozen_string_literal: true

# Homebrew formula for the Onde Inference CLI (`onde` binary).
class Onde < Formula
  desc 'Command-line interface for Onde Inference'
  homepage 'https://ondeinference.com'
  version '0.8.0'
  license 'MIT OR Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/ondeinference/onde-cli/releases/download/v0.8.0/onde-macos-arm64.tar.gz'
      sha256 'fcd59cd559fb4a569ef03687566fadce2102069eb71a3a01dced4f67967611dc'
    end
    on_intel do
      url 'https://github.com/ondeinference/onde-cli/releases/download/v0.8.0/onde-macos-amd64.tar.gz'
      sha256 '9e006281be2f190b51beaf3af824e815227ae1e7571b3aa79a51a0e68d707424'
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
