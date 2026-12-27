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
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.1/imgcompress-2026.12.27.1-macos-universal.tar.gz"
      sha256 "3704a80d74b084192b615860ed3a917369de6a182e7bb76922d1065761a2e7f7"
    end
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.1/imgcompress-2026.12.27.1-macos-universal.tar.gz"
      sha256 "3704a80d74b084192b615860ed3a917369de6a182e7bb76922d1065761a2e7f7"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.1/imgcompress-2026.12.27.1-linux-x86_64.tar.gz"
      sha256 "8877a32d8cc62559cc9b1b3097401d1d97ee371ab3f452535a40d9f9c904d194"
    end
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.1/imgcompress-2026.12.27.1-linux-aarch64.tar.gz"
      sha256 "fcc241690d85fea1f2217ecc64c01049a2d62173552809890548c509b230edab"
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
