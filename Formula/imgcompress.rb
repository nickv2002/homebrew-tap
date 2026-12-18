class Imgcompress < Formula
  desc "Compress and convert PNG, JPEG, WebP, GIF, AVIF, JPEG XL and HEIC images"
  homepage "https://nickv2002.github.io/ImageCompress/"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # One universal tarball serves both Mac architectures.
  on_macos do
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.18.1/imgcompress-2026.12.18.1-macos-universal.tar.gz"
      sha256 "af19ae66e236ca7cadefe61330e5f9983a2d4770cb185bd3d2dca7c612e7bea5"
    end
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.18.1/imgcompress-2026.12.18.1-macos-universal.tar.gz"
      sha256 "af19ae66e236ca7cadefe61330e5f9983a2d4770cb185bd3d2dca7c612e7bea5"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.18.1/imgcompress-2026.12.18.1-linux-x86_64.tar.gz"
      sha256 "77310d3dde2f1af4e84d0a9176d0bc3c65c7badae7b6704a9a3a5c74337d95fe"
    end
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.18.1/imgcompress-2026.12.18.1-linux-aarch64.tar.gz"
      sha256 "d077693686e5f40091baecd3d1871536ec531f494ae79a73c0b9588d83ce8fee"
    end
  end

  def install
    # gifsicle stays private to imgcompress (in libexec) so it never clashes with Homebrew's gifsicle;
    # imgcompress resolves its bin/ link and finds it there.
    libexec.install "imgcompress", "gifsicle"
    (libexec/"licenses").install Dir["licenses/*"] if File.directory?("licenses")
    bin.install_symlink libexec/"imgcompress"
    generate_completions_from_executable(bin/"imgcompress", "completions")
    (man1/"imgcompress.1").write Utils.safe_popen_read(bin/"imgcompress", "man")
  end

  test do
    system bin/"imgcompress", "tools", "--check" # fails if the bundled gifsicle is not found
  end
end
