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
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.2/imgcompress-2026.12.27.2-macos-universal.tar.gz"
      sha256 "3eba830e6d07e55d3cef3b5572664ec92d85dae8651bf67040979ebd9cfea19c"
    end
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.2/imgcompress-2026.12.27.2-macos-universal.tar.gz"
      sha256 "3eba830e6d07e55d3cef3b5572664ec92d85dae8651bf67040979ebd9cfea19c"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.2/imgcompress-2026.12.27.2-linux-x86_64.tar.gz"
      sha256 "5885ed28adf02c0c6e1691db3d9e756dda7646f718308ce111ec4ff90282b13d"
    end
    on_arm do
      url "https://github.com/nickv2002/ImageCompress/releases/download/v2026.12.27.2/imgcompress-2026.12.27.2-linux-aarch64.tar.gz"
      sha256 "f77509df7aba58d99a3a9ad174e0bcdb76edf804252fd1af4c06f041e20d7216"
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
